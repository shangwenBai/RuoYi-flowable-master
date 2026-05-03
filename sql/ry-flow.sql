/*
 Navicat Premium Data Transfer

 Source Server         : local
 Source Server Type    : MySQL
 Source Server Version : 50744
 Source Host           : localhost:3306
 Source Schema         : ry-flow

 Target Server Type    : MySQL
 Target Server Version : 50744
 File Encoding         : 65001

 Date: 03/05/2026 20:58:29
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for act_app_appdef
-- ----------------------------
DROP TABLE IF EXISTS `act_app_appdef`;
CREATE TABLE `act_app_appdef`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `REV_` int(11) NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `VERSION_` int(11) NOT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_APP_DEF_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE,
  INDEX `ACT_IDX_APP_DEF_DPLY`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_APP_DEF_DPLY` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_app_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_app_appdef
-- ----------------------------

-- ----------------------------
-- Table structure for act_app_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `act_app_databasechangelog`;
CREATE TABLE `act_app_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `DATEEXECUTED` datetime NOT NULL,
  `ORDEREXECUTED` int(11) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_app_databasechangelog
-- ----------------------------
INSERT INTO `act_app_databasechangelog` VALUES ('1', 'flowable', 'org/flowable/app/db/liquibase/flowable-app-db-changelog.xml', '2025-09-26 11:33:07', 1, 'EXECUTED', '8:496fc778bdf2ab13f2e1926d0e63e0a2', 'createTable tableName=ACT_APP_DEPLOYMENT; createTable tableName=ACT_APP_DEPLOYMENT_RESOURCE; addForeignKeyConstraint baseTableName=ACT_APP_DEPLOYMENT_RESOURCE, constraintName=ACT_FK_APP_RSRC_DPL, referencedTableName=ACT_APP_DEPLOYMENT; createIndex...', '', NULL, '4.3.5', NULL, NULL, '8886152009');
INSERT INTO `act_app_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/app/db/liquibase/flowable-app-db-changelog.xml', '2025-09-26 11:33:07', 2, 'EXECUTED', '8:ccea9ebfb6c1f8367ca4dd473fcbb7db', 'modifyDataType columnName=DEPLOY_TIME_, tableName=ACT_APP_DEPLOYMENT', '', NULL, '4.3.5', NULL, NULL, '8886152009');
INSERT INTO `act_app_databasechangelog` VALUES ('3', 'flowable', 'org/flowable/app/db/liquibase/flowable-app-db-changelog.xml', '2025-09-26 11:33:07', 3, 'EXECUTED', '8:f1f8aff320aade831944ebad24355f3d', 'createIndex indexName=ACT_IDX_APP_DEF_UNIQ, tableName=ACT_APP_APPDEF', '', NULL, '4.3.5', NULL, NULL, '8886152009');

-- ----------------------------
-- Table structure for act_app_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `act_app_databasechangeloglock`;
CREATE TABLE `act_app_databasechangeloglock`  (
  `ID` int(11) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_app_databasechangeloglock
-- ----------------------------
INSERT INTO `act_app_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for act_app_deployment
-- ----------------------------
DROP TABLE IF EXISTS `act_app_deployment`;
CREATE TABLE `act_app_deployment`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_app_deployment
-- ----------------------------

-- ----------------------------
-- Table structure for act_app_deployment_resource
-- ----------------------------
DROP TABLE IF EXISTS `act_app_deployment_resource`;
CREATE TABLE `act_app_deployment_resource`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_BYTES_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_APP_RSRC_DPL`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_APP_RSRC_DPL` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_app_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_app_deployment_resource
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_casedef
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_casedef`;
CREATE TABLE `act_cmmn_casedef`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `REV_` int(11) NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `VERSION_` int(11) NOT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `HAS_GRAPHICAL_NOTATION_` bit(1) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `DGRM_RESOURCE_NAME_` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `HAS_START_FORM_KEY_` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_CASE_DEF_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE,
  INDEX `ACT_IDX_CASE_DEF_DPLY`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_CASE_DEF_DPLY` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_cmmn_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_casedef
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_databasechangelog`;
CREATE TABLE `act_cmmn_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `DATEEXECUTED` datetime NOT NULL,
  `ORDEREXECUTED` int(11) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_databasechangelog
-- ----------------------------
INSERT INTO `act_cmmn_databasechangelog` VALUES ('1', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:06', 1, 'EXECUTED', '8:8b4b922d90b05ff27483abefc9597aa6', 'createTable tableName=ACT_CMMN_DEPLOYMENT; createTable tableName=ACT_CMMN_DEPLOYMENT_RESOURCE; addForeignKeyConstraint baseTableName=ACT_CMMN_DEPLOYMENT_RESOURCE, constraintName=ACT_FK_CMMN_RSRC_DPL, referencedTableName=ACT_CMMN_DEPLOYMENT; create...', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:06', 2, 'EXECUTED', '8:65e39b3d385706bb261cbeffe7533cbe', 'addColumn tableName=ACT_CMMN_CASEDEF; addColumn tableName=ACT_CMMN_DEPLOYMENT_RESOURCE; addColumn tableName=ACT_CMMN_RU_CASE_INST; addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('3', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:06', 3, 'EXECUTED', '8:c01f6e802b49436b4489040da3012359', 'addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_RU_CASE_INST; createIndex indexName=ACT_IDX_PLAN_ITEM_STAGE_INST, tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableNam...', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('4', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:06', 4, 'EXECUTED', '8:e40d29cb79345b7fb5afd38a7f0ba8fc', 'createTable tableName=ACT_CMMN_HI_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_RU_MIL_INST; addColumn tableName=ACT_CMMN_HI_MIL_INST', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('5', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 5, 'EXECUTED', '8:70349de472f87368dcdec971a10311a0', 'modifyDataType columnName=DEPLOY_TIME_, tableName=ACT_CMMN_DEPLOYMENT; modifyDataType columnName=START_TIME_, tableName=ACT_CMMN_RU_CASE_INST; modifyDataType columnName=START_TIME_, tableName=ACT_CMMN_RU_PLAN_ITEM_INST; modifyDataType columnName=T...', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('6', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 6, 'EXECUTED', '8:10e82e26a7fee94c32a92099c059c18c', 'createIndex indexName=ACT_IDX_CASE_DEF_UNIQ, tableName=ACT_CMMN_CASEDEF', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('7', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 7, 'EXECUTED', '8:530bc81a1e30618ccf4a2da1f7c6c043', 'renameColumn newColumnName=CREATE_TIME_, oldColumnName=START_TIME_, tableName=ACT_CMMN_RU_PLAN_ITEM_INST; renameColumn newColumnName=CREATE_TIME_, oldColumnName=CREATED_TIME_, tableName=ACT_CMMN_HI_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_RU_P...', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('8', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 8, 'EXECUTED', '8:e8c2eb1ce28bc301efe07e0e29757781', 'addColumn tableName=ACT_CMMN_HI_PLAN_ITEM_INST', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('9', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 9, 'EXECUTED', '8:4cb4782b9bdec5ced2a64c525aa7b3a0', 'addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_HI_PLAN_ITEM_INST', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('10', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 10, 'EXECUTED', '8:341c16be247f5d17badc9809da8691f9', 'addColumn tableName=ACT_CMMN_RU_CASE_INST; addColumn tableName=ACT_CMMN_RU_CASE_INST; createIndex indexName=ACT_IDX_CASE_INST_REF_ID_, tableName=ACT_CMMN_RU_CASE_INST; addColumn tableName=ACT_CMMN_HI_CASE_INST; addColumn tableName=ACT_CMMN_HI_CASE...', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('11', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 11, 'EXECUTED', '8:d7c4da9276bcfffbfb0ebfb25e3f7b05', 'addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_HI_PLAN_ITEM_INST', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('12', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 12, 'EXECUTED', '8:adf4ecc45f2aa9a44a5626b02e1d6f98', 'addColumn tableName=ACT_CMMN_RU_CASE_INST', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('13', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 13, 'EXECUTED', '8:7550626f964ab5518464709408333ec1', 'addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_HI_PLAN_ITEM_INST', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('14', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 14, 'EXECUTED', '8:086b40b3a05596dcc8a8d7479922d494', 'addColumn tableName=ACT_CMMN_RU_CASE_INST; addColumn tableName=ACT_CMMN_HI_CASE_INST', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('16', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 15, 'EXECUTED', '8:a697a222ddd99dd15b36516a252f1c63', 'addColumn tableName=ACT_CMMN_RU_CASE_INST; addColumn tableName=ACT_CMMN_HI_CASE_INST', '', NULL, '4.3.5', NULL, NULL, '8886150059');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('17', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2025-09-26 11:33:07', 16, 'EXECUTED', '8:d3706c5813a9b97fd2a59d12a9523946', 'createIndex indexName=ACT_IDX_HI_CASE_INST_END, tableName=ACT_CMMN_HI_CASE_INST', '', NULL, '4.3.5', NULL, NULL, '8886150059');

-- ----------------------------
-- Table structure for act_cmmn_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_databasechangeloglock`;
CREATE TABLE `act_cmmn_databasechangeloglock`  (
  `ID` int(11) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_databasechangeloglock
-- ----------------------------
INSERT INTO `act_cmmn_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for act_cmmn_deployment
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_deployment`;
CREATE TABLE `act_cmmn_deployment`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) NULL DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_deployment
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_deployment_resource
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_deployment_resource`;
CREATE TABLE `act_cmmn_deployment_resource`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_BYTES_` longblob NULL,
  `GENERATED_` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_CMMN_RSRC_DPL`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_CMMN_RSRC_DPL` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_cmmn_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_deployment_resource
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_hi_case_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_hi_case_inst`;
CREATE TABLE `act_cmmn_hi_case_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `REV_` int(11) NOT NULL,
  `BUSINESS_KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PARENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `STATE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NULL DEFAULT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CALLBACK_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CALLBACK_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LAST_REACTIVATION_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_REACTIVATION_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `BUSINESS_STATUS_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_CASE_INST_END`(`END_TIME_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_hi_case_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_hi_mil_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_hi_mil_inst`;
CREATE TABLE `act_cmmn_hi_mil_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `REV_` int(11) NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `TIME_STAMP_` datetime(3) NULL DEFAULT NULL,
  `CASE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_hi_mil_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_hi_plan_item_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_hi_plan_item_inst`;
CREATE TABLE `act_cmmn_hi_plan_item_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `REV_` int(11) NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `STATE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CASE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `STAGE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `IS_STAGE_` bit(1) NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ITEM_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ITEM_DEFINITION_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_AVAILABLE_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_ENABLED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_DISABLED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_STARTED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_SUSPENDED_TIME_` datetime(3) NULL DEFAULT NULL,
  `COMPLETED_TIME_` datetime(3) NULL DEFAULT NULL,
  `OCCURRED_TIME_` datetime(3) NULL DEFAULT NULL,
  `TERMINATED_TIME_` datetime(3) NULL DEFAULT NULL,
  `EXIT_TIME_` datetime(3) NULL DEFAULT NULL,
  `ENDED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_UPDATED_TIME_` datetime(3) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `ENTRY_CRITERION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `EXIT_CRITERION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `SHOW_IN_OVERVIEW_` bit(1) NULL DEFAULT NULL,
  `EXTRA_VALUE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DERIVED_CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LAST_UNAVAILABLE_TIME_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_hi_plan_item_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_ru_case_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_ru_case_inst`;
CREATE TABLE `act_cmmn_ru_case_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `REV_` int(11) NOT NULL,
  `BUSINESS_KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PARENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `STATE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CALLBACK_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CALLBACK_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `LOCK_TIME_` datetime(3) NULL DEFAULT NULL,
  `IS_COMPLETEABLE_` bit(1) NULL DEFAULT NULL,
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LAST_REACTIVATION_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_REACTIVATION_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `BUSINESS_STATUS_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_CASE_INST_CASE_DEF`(`CASE_DEF_ID_`) USING BTREE,
  INDEX `ACT_IDX_CASE_INST_PARENT`(`PARENT_ID_`) USING BTREE,
  INDEX `ACT_IDX_CASE_INST_REF_ID_`(`REFERENCE_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_CASE_INST_CASE_DEF` FOREIGN KEY (`CASE_DEF_ID_`) REFERENCES `act_cmmn_casedef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_ru_case_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_ru_mil_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_ru_mil_inst`;
CREATE TABLE `act_cmmn_ru_mil_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `TIME_STAMP_` datetime(3) NULL DEFAULT NULL,
  `CASE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_MIL_CASE_DEF`(`CASE_DEF_ID_`) USING BTREE,
  INDEX `ACT_IDX_MIL_CASE_INST`(`CASE_INST_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_MIL_CASE_DEF` FOREIGN KEY (`CASE_DEF_ID_`) REFERENCES `act_cmmn_casedef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_MIL_CASE_INST` FOREIGN KEY (`CASE_INST_ID_`) REFERENCES `act_cmmn_ru_case_inst` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_ru_mil_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_ru_plan_item_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_ru_plan_item_inst`;
CREATE TABLE `act_cmmn_ru_plan_item_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `REV_` int(11) NOT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CASE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `STAGE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `IS_STAGE_` bit(1) NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `STATE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `ITEM_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ITEM_DEFINITION_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `IS_COMPLETEABLE_` bit(1) NULL DEFAULT NULL,
  `IS_COUNT_ENABLED_` bit(1) NULL DEFAULT NULL,
  `VAR_COUNT_` int(11) NULL DEFAULT NULL,
  `SENTRY_PART_INST_COUNT_` int(11) NULL DEFAULT NULL,
  `LAST_AVAILABLE_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_ENABLED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_DISABLED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_STARTED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_SUSPENDED_TIME_` datetime(3) NULL DEFAULT NULL,
  `COMPLETED_TIME_` datetime(3) NULL DEFAULT NULL,
  `OCCURRED_TIME_` datetime(3) NULL DEFAULT NULL,
  `TERMINATED_TIME_` datetime(3) NULL DEFAULT NULL,
  `EXIT_TIME_` datetime(3) NULL DEFAULT NULL,
  `ENDED_TIME_` datetime(3) NULL DEFAULT NULL,
  `ENTRY_CRITERION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `EXIT_CRITERION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `EXTRA_VALUE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DERIVED_CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LAST_UNAVAILABLE_TIME_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_PLAN_ITEM_CASE_DEF`(`CASE_DEF_ID_`) USING BTREE,
  INDEX `ACT_IDX_PLAN_ITEM_CASE_INST`(`CASE_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_PLAN_ITEM_STAGE_INST`(`STAGE_INST_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_PLAN_ITEM_CASE_DEF` FOREIGN KEY (`CASE_DEF_ID_`) REFERENCES `act_cmmn_casedef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_PLAN_ITEM_CASE_INST` FOREIGN KEY (`CASE_INST_ID_`) REFERENCES `act_cmmn_ru_case_inst` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_ru_plan_item_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_ru_sentry_part_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_ru_sentry_part_inst`;
CREATE TABLE `act_cmmn_ru_sentry_part_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `REV_` int(11) NOT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CASE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PLAN_ITEM_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ON_PART_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `IF_PART_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TIME_STAMP_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_SENTRY_CASE_DEF`(`CASE_DEF_ID_`) USING BTREE,
  INDEX `ACT_IDX_SENTRY_CASE_INST`(`CASE_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_SENTRY_PLAN_ITEM`(`PLAN_ITEM_INST_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_SENTRY_CASE_DEF` FOREIGN KEY (`CASE_DEF_ID_`) REFERENCES `act_cmmn_casedef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SENTRY_CASE_INST` FOREIGN KEY (`CASE_INST_ID_`) REFERENCES `act_cmmn_ru_case_inst` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SENTRY_PLAN_ITEM` FOREIGN KEY (`PLAN_ITEM_INST_ID_`) REFERENCES `act_cmmn_ru_plan_item_inst` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_ru_sentry_part_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_co_content_item
-- ----------------------------
DROP TABLE IF EXISTS `act_co_content_item`;
CREATE TABLE `act_co_content_item`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `MIME_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TASK_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTENT_STORE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTENT_STORE_NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `FIELD_` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTENT_AVAILABLE_` bit(1) NULL DEFAULT b'0',
  `CREATED_` timestamp(6) NULL DEFAULT NULL,
  `CREATED_BY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LAST_MODIFIED_` timestamp(6) NULL DEFAULT NULL,
  `LAST_MODIFIED_BY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTENT_SIZE_` bigint(20) NULL DEFAULT 0,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `idx_contitem_taskid`(`TASK_ID_`) USING BTREE,
  INDEX `idx_contitem_procid`(`PROC_INST_ID_`) USING BTREE,
  INDEX `idx_contitem_scope`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_co_content_item
-- ----------------------------

-- ----------------------------
-- Table structure for act_co_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `act_co_databasechangelog`;
CREATE TABLE `act_co_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `DATEEXECUTED` datetime NOT NULL,
  `ORDEREXECUTED` int(11) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_co_databasechangelog
-- ----------------------------
INSERT INTO `act_co_databasechangelog` VALUES ('1', 'activiti', 'org/flowable/content/db/liquibase/flowable-content-db-changelog.xml', '2025-09-26 11:33:05', 1, 'EXECUTED', '8:7644d7165cfe799200a2abdd3419e8b6', 'createTable tableName=ACT_CO_CONTENT_ITEM; createIndex indexName=idx_contitem_taskid, tableName=ACT_CO_CONTENT_ITEM; createIndex indexName=idx_contitem_procid, tableName=ACT_CO_CONTENT_ITEM', '', NULL, '4.3.5', NULL, NULL, '8886149721');
INSERT INTO `act_co_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/content/db/liquibase/flowable-content-db-changelog.xml', '2025-09-26 11:33:05', 2, 'EXECUTED', '8:fe7b11ac7dbbf9c43006b23bbab60bab', 'addColumn tableName=ACT_CO_CONTENT_ITEM; createIndex indexName=idx_contitem_scope, tableName=ACT_CO_CONTENT_ITEM', '', NULL, '4.3.5', NULL, NULL, '8886149721');

-- ----------------------------
-- Table structure for act_co_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `act_co_databasechangeloglock`;
CREATE TABLE `act_co_databasechangeloglock`  (
  `ID` int(11) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_co_databasechangeloglock
-- ----------------------------
INSERT INTO `act_co_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for act_dmn_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_databasechangelog`;
CREATE TABLE `act_dmn_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `DATEEXECUTED` datetime NOT NULL,
  `ORDEREXECUTED` int(11) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_databasechangelog
-- ----------------------------
INSERT INTO `act_dmn_databasechangelog` VALUES ('1', 'activiti', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2025-09-26 11:33:04', 1, 'EXECUTED', '8:c8701f1c71018b55029f450b2e9a10a1', 'createTable tableName=ACT_DMN_DEPLOYMENT; createTable tableName=ACT_DMN_DEPLOYMENT_RESOURCE; createTable tableName=ACT_DMN_DECISION_TABLE', '', NULL, '4.3.5', NULL, NULL, '8886149018');
INSERT INTO `act_dmn_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2025-09-26 11:33:04', 2, 'EXECUTED', '8:47f94b27feb7df8a30d4e338c7bd5fb8', 'createTable tableName=ACT_DMN_HI_DECISION_EXECUTION', '', NULL, '4.3.5', NULL, NULL, '8886149018');
INSERT INTO `act_dmn_databasechangelog` VALUES ('3', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2025-09-26 11:33:04', 3, 'EXECUTED', '8:ac17eae89fbdccb6e08daf3c7797b579', 'addColumn tableName=ACT_DMN_HI_DECISION_EXECUTION', '', NULL, '4.3.5', NULL, NULL, '8886149018');
INSERT INTO `act_dmn_databasechangelog` VALUES ('4', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2025-09-26 11:33:04', 4, 'EXECUTED', '8:f73aabc4529e7292c2942073d1cff6f9', 'dropColumn columnName=PARENT_DEPLOYMENT_ID_, tableName=ACT_DMN_DECISION_TABLE', '', NULL, '4.3.5', NULL, NULL, '8886149018');
INSERT INTO `act_dmn_databasechangelog` VALUES ('5', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2025-09-26 11:33:04', 5, 'EXECUTED', '8:3e03528582dd4eeb4eb41f9b9539140d', 'modifyDataType columnName=DEPLOY_TIME_, tableName=ACT_DMN_DEPLOYMENT; modifyDataType columnName=START_TIME_, tableName=ACT_DMN_HI_DECISION_EXECUTION; modifyDataType columnName=END_TIME_, tableName=ACT_DMN_HI_DECISION_EXECUTION', '', NULL, '4.3.5', NULL, NULL, '8886149018');
INSERT INTO `act_dmn_databasechangelog` VALUES ('6', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2025-09-26 11:33:04', 6, 'EXECUTED', '8:646c6a061e0b6e8a62e69844ff96abb0', 'createIndex indexName=ACT_IDX_DEC_TBL_UNIQ, tableName=ACT_DMN_DECISION_TABLE', '', NULL, '4.3.5', NULL, NULL, '8886149018');
INSERT INTO `act_dmn_databasechangelog` VALUES ('7', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2025-09-26 11:33:04', 7, 'EXECUTED', '8:215a499ff7ae77685b55355245b8b708', 'dropIndex indexName=ACT_IDX_DEC_TBL_UNIQ, tableName=ACT_DMN_DECISION_TABLE; renameTable newTableName=ACT_DMN_DECISION, oldTableName=ACT_DMN_DECISION_TABLE; createIndex indexName=ACT_IDX_DMN_DEC_UNIQ, tableName=ACT_DMN_DECISION', '', NULL, '4.3.5', NULL, NULL, '8886149018');
INSERT INTO `act_dmn_databasechangelog` VALUES ('8', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2025-09-26 11:33:05', 8, 'EXECUTED', '8:5355bee389318afed91a11702f2df032', 'addColumn tableName=ACT_DMN_DECISION', '', NULL, '4.3.5', NULL, NULL, '8886149018');
INSERT INTO `act_dmn_databasechangelog` VALUES ('9', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2025-09-26 11:33:05', 9, 'EXECUTED', '8:0fe82086431b1953d293f0199f805876', 'createIndex indexName=ACT_IDX_DMN_INSTANCE_ID, tableName=ACT_DMN_HI_DECISION_EXECUTION', '', NULL, '4.3.5', NULL, NULL, '8886149018');

-- ----------------------------
-- Table structure for act_dmn_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_databasechangeloglock`;
CREATE TABLE `act_dmn_databasechangeloglock`  (
  `ID` int(11) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_databasechangeloglock
-- ----------------------------
INSERT INTO `act_dmn_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for act_dmn_decision
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_decision`;
CREATE TABLE `act_dmn_decision`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `VERSION_` int(11) NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DECISION_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_DMN_DEC_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_decision
-- ----------------------------

-- ----------------------------
-- Table structure for act_dmn_deployment
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_deployment`;
CREATE TABLE `act_dmn_deployment`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_deployment
-- ----------------------------

-- ----------------------------
-- Table structure for act_dmn_deployment_resource
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_deployment_resource`;
CREATE TABLE `act_dmn_deployment_resource`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_BYTES_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_deployment_resource
-- ----------------------------

-- ----------------------------
-- Table structure for act_dmn_hi_decision_execution
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_hi_decision_execution`;
CREATE TABLE `act_dmn_hi_decision_execution`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `DECISION_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NULL DEFAULT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `INSTANCE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ACTIVITY_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `FAILED_` bit(1) NULL DEFAULT b'0',
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `EXECUTION_JSON_` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_DMN_INSTANCE_ID`(`INSTANCE_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_hi_decision_execution
-- ----------------------------

-- ----------------------------
-- Table structure for act_evt_log
-- ----------------------------
DROP TABLE IF EXISTS `act_evt_log`;
CREATE TABLE `act_evt_log`  (
  `LOG_NR_` bigint(20) NOT NULL AUTO_INCREMENT,
  `TYPE_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TIME_STAMP_` timestamp(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `USER_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DATA_` longblob NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `LOCK_TIME_` timestamp(3) NULL DEFAULT NULL,
  `IS_PROCESSED_` tinyint(4) NULL DEFAULT 0,
  PRIMARY KEY (`LOG_NR_`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_evt_log
-- ----------------------------

-- ----------------------------
-- Table structure for act_fo_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_databasechangelog`;
CREATE TABLE `act_fo_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `DATEEXECUTED` datetime NOT NULL,
  `ORDEREXECUTED` int(11) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_databasechangelog
-- ----------------------------
INSERT INTO `act_fo_databasechangelog` VALUES ('1', 'activiti', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2025-09-26 11:33:05', 1, 'EXECUTED', '8:033ebf9380889aed7c453927ecc3250d', 'createTable tableName=ACT_FO_FORM_DEPLOYMENT; createTable tableName=ACT_FO_FORM_RESOURCE; createTable tableName=ACT_FO_FORM_DEFINITION; createTable tableName=ACT_FO_FORM_INSTANCE', '', NULL, '4.3.5', NULL, NULL, '8886149426');
INSERT INTO `act_fo_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2025-09-26 11:33:05', 2, 'EXECUTED', '8:986365ceb40445ce3b27a8e6b40f159b', 'addColumn tableName=ACT_FO_FORM_INSTANCE', '', NULL, '4.3.5', NULL, NULL, '8886149426');
INSERT INTO `act_fo_databasechangelog` VALUES ('3', 'flowable', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2025-09-26 11:33:05', 3, 'EXECUTED', '8:abf482518ceb09830ef674e52c06bf15', 'dropColumn columnName=PARENT_DEPLOYMENT_ID_, tableName=ACT_FO_FORM_DEFINITION', '', NULL, '4.3.5', NULL, NULL, '8886149426');
INSERT INTO `act_fo_databasechangelog` VALUES ('4', 'flowable', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2025-09-26 11:33:05', 4, 'EXECUTED', '8:2087829f22a4b2298dbf530681c74854', 'modifyDataType columnName=DEPLOY_TIME_, tableName=ACT_FO_FORM_DEPLOYMENT; modifyDataType columnName=SUBMITTED_DATE_, tableName=ACT_FO_FORM_INSTANCE', '', NULL, '4.3.5', NULL, NULL, '8886149426');
INSERT INTO `act_fo_databasechangelog` VALUES ('5', 'flowable', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2025-09-26 11:33:05', 5, 'EXECUTED', '8:b4be732b89e5ca028bdd520c6ad4d446', 'createIndex indexName=ACT_IDX_FORM_DEF_UNIQ, tableName=ACT_FO_FORM_DEFINITION', '', NULL, '4.3.5', NULL, NULL, '8886149426');
INSERT INTO `act_fo_databasechangelog` VALUES ('6', 'flowable', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2025-09-26 11:33:05', 6, 'EXECUTED', '8:384bbd364a649b67c3ca1bcb72fe537f', 'createIndex indexName=ACT_IDX_FORM_TASK, tableName=ACT_FO_FORM_INSTANCE; createIndex indexName=ACT_IDX_FORM_PROC, tableName=ACT_FO_FORM_INSTANCE; createIndex indexName=ACT_IDX_FORM_SCOPE, tableName=ACT_FO_FORM_INSTANCE', '', NULL, '4.3.5', NULL, NULL, '8886149426');

-- ----------------------------
-- Table structure for act_fo_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_databasechangeloglock`;
CREATE TABLE `act_fo_databasechangeloglock`  (
  `ID` int(11) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_databasechangeloglock
-- ----------------------------
INSERT INTO `act_fo_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for act_fo_form_definition
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_form_definition`;
CREATE TABLE `act_fo_form_definition`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `VERSION_` int(11) NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_FORM_DEF_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_form_definition
-- ----------------------------

-- ----------------------------
-- Table structure for act_fo_form_deployment
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_form_deployment`;
CREATE TABLE `act_fo_form_deployment`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_form_deployment
-- ----------------------------

-- ----------------------------
-- Table structure for act_fo_form_instance
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_form_instance`;
CREATE TABLE `act_fo_form_instance`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `FORM_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `TASK_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `SUBMITTED_DATE_` datetime(3) NULL DEFAULT NULL,
  `SUBMITTED_BY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `FORM_VALUES_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_FORM_TASK`(`TASK_ID_`) USING BTREE,
  INDEX `ACT_IDX_FORM_PROC`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_FORM_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_form_instance
-- ----------------------------

-- ----------------------------
-- Table structure for act_fo_form_resource
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_form_resource`;
CREATE TABLE `act_fo_form_resource`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_BYTES_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_form_resource
-- ----------------------------

-- ----------------------------
-- Table structure for act_ge_bytearray
-- ----------------------------
DROP TABLE IF EXISTS `act_ge_bytearray`;
CREATE TABLE `act_ge_bytearray`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `BYTES_` longblob NULL,
  `GENERATED_` tinyint(4) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_FK_BYTEARR_DEPL`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_BYTEARR_DEPL` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_re_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ge_bytearray
-- ----------------------------
INSERT INTO `act_ge_bytearray` VALUES ('2522', 1, '项目经理.bpmn', '2521', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C2220786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E63652220786D6C6E733A62706D6E64693D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F44492220786D6C6E733A6F6D6764633D22687474703A2F2F7777772E6F6D672E6F72672F737065632F44442F32303130303532342F44432220786D6C6E733A666C6F7761626C653D22687474703A2F2F666C6F7761626C652E6F72672F62706D6E2220786D6C6E733A64693D22687474703A2F2F7777772E6F6D672E6F72672F737065632F44442F32303130303532342F44492220786D6C6E733A7873643D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D6122207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D22666C6F775F756472737564656322206E616D653D22E9A1B9E79BAEE7BB8FE79086223E0A202020203C73746172744576656E742069643D224576656E745F306E626436657322206E616D653D22E5BC80E5A78B223E0A2020202020203C6F7574676F696E673E466C6F775F303968766B62733C2F6F7574676F696E673E0A202020203C2F73746172744576656E743E0A202020203C757365725461736B2069643D2241637469766974795F306F663368636F22206E616D653D22E794B3E8AFB7E4BABA223E0A2020202020203C696E636F6D696E673E466C6F775F303968766B62733C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F317071356963653C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F303968766B62732220736F757263655265663D224576656E745F306E626436657322207461726765745265663D2241637469766974795F306F663368636F22202F3E0A202020203C6578636C7573697665476174657761792069643D22476174657761795F31646B777A696E22206E616D653D22E8AFB7E58187E5A4A9E695B0E588A4E696AD223E0A2020202020203C696E636F6D696E673E466C6F775F317071356963653C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F3162746679386A3C2F6F7574676F696E673E0A2020202020203C6F7574676F696E673E466C6F775F317132376B35673C2F6F7574676F696E673E0A202020203C2F6578636C7573697665476174657761793E0A202020203C73657175656E6365466C6F772069643D22466C6F775F317071356963652220736F757263655265663D2241637469766974795F306F663368636F22207461726765745265663D22476174657761795F31646B777A696E22202F3E0A202020203C757365725461736B2069643D2241637469766974795F3038647079766522206E616D653D22E891A3E4BA8BE995BF2220666C6F7761626C653A61737369676E65653D2231322220666C6F7761626C653A75736572547970653D2261737369676E65652220666C6F7761626C653A64617461547970653D226669786564223E0A2020202020203C696E636F6D696E673E466C6F775F3162746679386A3C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F3037786F6A61673C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F3162746679386A22206E616D653D22E5A4A7E4BA8EE7AD89E4BA8E33E5A4A92220736F757263655265663D22476174657761795F31646B777A696E22207461726765745265663D2241637469766974795F30386470797665223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B207661636174696F6E5F646179202667743B20273327207D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C757365725461736B2069643D2241637469766974795F3133786431667122206E616D653D22E9A1B9E79BAEE7BB8FE790862220666C6F7761626C653A61737369676E65653D2231302220666C6F7761626C653A75736572547970653D2261737369676E65652220666C6F7761626C653A64617461547970653D226669786564223E0A2020202020203C696E636F6D696E673E466C6F775F317132376B35673C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F30687263616B653C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F317132376B356722206E616D653D22E5B08FE4BA8EE7AD89E4BA8E33E5A4A92220736F757263655265663D22476174657761795F31646B777A696E22207461726765745265663D2241637469766974795F31337864316671223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B207661636174696F6E5F64617920266C743B3D20273327207D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C757365725461736B2069643D2241637469766974795F3134333766766522206E616D653D22E4BABAE58A9B223E0A2020202020203C696E636F6D696E673E466C6F775F30687263616B653C2F696E636F6D696E673E0A2020202020203C696E636F6D696E673E466C6F775F3037786F6A61673C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F306674386C30773C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F30687263616B652220736F757263655265663D2241637469766974795F3133786431667122207461726765745265663D2241637469766974795F3134333766766522202F3E0A202020203C656E644576656E742069643D224576656E745F307A6A726E657222206E616D653D22E7BB93E69D9F223E0A2020202020203C696E636F6D696E673E466C6F775F306674386C30773C2F696E636F6D696E673E0A202020203C2F656E644576656E743E0A202020203C73657175656E6365466C6F772069643D22466C6F775F306674386C30772220736F757263655265663D2241637469766974795F3134333766766522207461726765745265663D224576656E745F307A6A726E657222202F3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F3037786F6A61672220736F757263655265663D2241637469766974795F3038647079766522207461726765745265663D2241637469766974795F3134333766766522202F3E0A20203C2F70726F636573733E0A20203C62706D6E64693A42504D4E4469616772616D2069643D2242504D4E4469616772616D5F666C6F77223E0A202020203C62706D6E64693A42504D4E506C616E652069643D2242504D4E506C616E655F666C6F77222062706D6E456C656D656E743D22666C6F775F7564727375646563223E0A2020202020203C62706D6E64693A42504D4E53686170652069643D224576656E745F306E62643665735F6469222062706D6E456C656D656E743D224576656E745F306E6264366573223E0A20202020202020203C6F6D6764633A426F756E647320783D222D3331382220793D223532222077696474683D22333622206865696768743D22333622202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D222D3331312220793D223935222077696474683D22323322206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F306F663368636F5F6469222062706D6E456C656D656E743D2241637469766974795F306F663368636F223E0A20202020202020203C6F6D6764633A426F756E647320783D222D3233302220793D223330222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D22476174657761795F31646B777A696E5F6469222062706D6E456C656D656E743D22476174657761795F31646B777A696E222069734D61726B657256697369626C653D2274727565223E0A20202020202020203C6F6D6764633A426F756E647320783D222D35352220793D223435222077696474683D22353022206865696768743D22353022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D2231372220793D223630222077696474683D22363722206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F303864707976655F6469222062706D6E456C656D656E743D2241637469766974795F30386470797665223E0A20202020202020203C6F6D6764633A426F756E647320783D2235302220793D222D313130222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F313378643166715F6469222062706D6E456C656D656E743D2241637469766974795F31337864316671223E0A20202020202020203C6F6D6764633A426F756E647320783D2235302220793D22313430222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F313433376676655F6469222062706D6E456C656D656E743D2241637469766974795F31343337667665223E0A20202020202020203C6F6D6764633A426F756E647320783D223335302220793D223130222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D224576656E745F307A6A726E65725F6469222062706D6E456C656D656E743D224576656E745F307A6A726E6572223E0A20202020202020203C6F6D6764633A426F756E647320783D223539322220793D223332222077696474683D22333622206865696768743D22333622202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D223539392220793D223735222077696474683D22323322206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F303968766B62735F6469222062706D6E456C656D656E743D22466C6F775F303968766B6273223E0A20202020202020203C64693A776179706F696E7420783D222D3238322220793D22373022202F3E0A20202020202020203C64693A776179706F696E7420783D222D3233302220793D22373022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F317071356963655F6469222062706D6E456C656D656E743D22466C6F775F31707135696365223E0A20202020202020203C64693A776179706F696E7420783D222D3133302220793D22373022202F3E0A20202020202020203C64693A776179706F696E7420783D222D35352220793D22373022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F3162746679386A5F6469222062706D6E456C656D656E743D22466C6F775F3162746679386A223E0A20202020202020203C64693A776179706F696E7420783D222D33302220793D22343522202F3E0A20202020202020203C64693A776179706F696E7420783D222D33302220793D222D373022202F3E0A20202020202020203C64693A776179706F696E7420783D2235302220793D222D373022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D222D34362220793D222D3135222077696474683D22363222206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F317132376B35675F6469222062706D6E456C656D656E743D22466C6F775F317132376B3567223E0A20202020202020203C64693A776179706F696E7420783D222D33302220793D22393522202F3E0A20202020202020203C64693A776179706F696E7420783D222D33302220793D2231383022202F3E0A20202020202020203C64693A776179706F696E7420783D2235302220793D2231383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D222D34362220793D22313335222077696474683D22363222206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F30687263616B655F6469222062706D6E456C656D656E743D22466C6F775F30687263616B65223E0A20202020202020203C64693A776179706F696E7420783D223135302220793D2231383022202F3E0A20202020202020203C64693A776179706F696E7420783D223235302220793D2231383022202F3E0A20202020202020203C64693A776179706F696E7420783D223235302220793D22353022202F3E0A20202020202020203C64693A776179706F696E7420783D223335302220793D22353022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F306674386C30775F6469222062706D6E456C656D656E743D22466C6F775F306674386C3077223E0A20202020202020203C64693A776179706F696E7420783D223435302220793D22353022202F3E0A20202020202020203C64693A776179706F696E7420783D223539322220793D22353022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F3037786F6A61675F6469222062706D6E456C656D656E743D22466C6F775F3037786F6A6167223E0A20202020202020203C64693A776179706F696E7420783D223135302220793D222D373022202F3E0A20202020202020203C64693A776179706F696E7420783D223235302220793D222D373022202F3E0A20202020202020203C64693A776179706F696E7420783D223235302220793D22353022202F3E0A20202020202020203C64693A776179706F696E7420783D223335302220793D22353022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A202020203C2F62706D6E64693A42504D4E506C616E653E0A20203C2F62706D6E64693A42504D4E4469616772616D3E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('2523', 1, '项目经理.flow_udrsudec.png', '2521', 0x89504E470D0A1A0A0000000D49484452000003BC00000154080600000007CB30F100002B7D4944415478DAEDDD0B6C9DF57D37F0BC131D656BD7A21565D58628AF10AA5045ABAE88A2952D4374B095ADD0125C8790A4017A49217128342A6D5A2EEBB894056227655533C252469BE52D298D585A6C1FC7B652670DAA584848D6BC24D0C49838E40D1042AEF4799FDFC18F39B6CFB11DC797739CCF47FA29E7F2F8F8609FFCF2FBF27F2E132600509192243969DBB66D2BD6AD5BF766636363525F5FAF46B91A1A1A9296969697D39AEA13090000304C22ECB6B6B6269D9D9DC9A14387D418D5EEDDBB93E6E6E657D3F07BA54F250000C03088955D61B76C42EFA1FAFAFACD3E95000000C32076631636CBA7D2C07BC4A71200006018C431A482665905DEC4A7120000601403EFEBAF7424DBD62F4D3635DC91AFB81D8F09A9022F000040C506DE7D7BDB938DBF989FFCF713B7F4A8782C9E1354055E0000808A0CBC3B36FDAC4FD8CD6AE7A65582AAC00B00005099817773D33D25036F3C27A80ABC00000015197837D6DF5632F0C67382AAC00B000020F02A81170000A05C026F9C95B954E08DE7045581170000A02203EFD6B58B4A06DE784E5015780100002A32F0EE69DF906C7CF2DB7D77674E1F8BE7045581170000A022036FD4F6A796F509BCF198902AF0020000546EE03D7830D9FACB07FBEECE9C3E16CF09AA022F000040C505DE7D7BDB93DFACAD2B790C6F3C17DB08AB022F0000406504DE8307938EADB9E4999FDF5A32EC6615DBC4B6567B055E000080B20EBC03ADEA5AED15780100002A32F00E6655B7BFD55EC155E005000028CBC03BD4B09B95E02AF00200009465E055022F000080C0AB045E000000815709BC00000002AFC00B000080C02BF002000020F00ABC00000002AF1278010000045E25F002000008BC4AE00500001078055E000000045E81170000008157E0050000107895C00B000020F02A811700006024545757D7A7F5098157E005000018573EF7B9CF2551117CABAAAA3E2EF00ABC000000E32AF016D4EA622BBE02AFC00B000050E981B77BC5B730F80ABC022F0000C0B808BC852BBEB1ABB3C02BF0020000951BEC543F25F09657F94C965FE9B200008C69E0F55338A6FF11B0BEAAAAEAB24993269D14DB9563E04DDF56F2E8A38F76DF5EBE7CF9805FF3F8E38F27679F7DF6A05EFB81071EE8BEFFEAABAFE61F5BB16285155EF41700000CA4151A787B04DD4C3904DE175F7C31B9E8A28BF215C13502E855575D55F47673737372E0C081E4FCF3CFCFD7B469D3F2CFBDFFFDEFCF57DC8E7AE8A187F2DBEFDCB9B3DFC01BF73FF8C10FDAA519FD05000003690506DEB6EAEAEACB7B07DD720ABC51FBF7EF4F5A5B5B93279E78221F42EFBCF3CEE4DE7BEFCDDF8E8A50DC7BFBAD5BB726975C72499FC01BABB5A5426CBCD6DAB56BBB577667CF9EED185EF41700000CA415F67329BAA25B8E8177C78E1DF9E09A85D7A889132726679C7146F7FD6C8577E3C68DDD5F17C1F6DDEF7E779FC0FBBEF7BD2FB9E28A2B4A06DE952B57E6FF7CEAA9A79CB40AFD05000003E978552E2BBCB19BF2D34F3F9DFCFDDFFF7D9FC0FBC94F7E3299356B569FAF39FDF4D3F3D53BF09E7BEEB93D02EFF6EDDB93BFFDDBBFED0ECDF17CDC8EDDA1B35DA2B35DA07BAF240BBCFA8B9F020000065281F7B8AB70C5B630F0C663D75D775DD1DDA0B3DB1162A3B2135845788D109D85E9ECF684AE5D9A7FFDEB5F275BB66CB1C28BFE0200808154E02D9FC09BADD846153B69D5FCF9F3939A9A9A3EBB40F73E6955DC5EBC78B1C08BFE0200808154E01DD98A70FAC20B2FE46F9F73CE39C95FFCC55FE46FC763719C6FE1EECF517182AB628177A06378B3C0BB67CF9EFCFDD8655AE0457F0100C0402AF08E583DF9E493C9D4A9538B9EB42A8269EF5D900B77558E6BF566D7D28DE0FCECB3CF960CBCFFF22FFF927CE8431FCA07DF7DFBF675AF069F75D6593D82B5C08BFE0200808154E03DAE8A4B0445A88DDFE58C1933BA576CCF3CF3CCEEC09B9D5939AEC3DBFB6B972D5B967F2E2E6334D0F78AED2EB8E0823E8FC72A729C34CB0A2FFA0B000006528177D8AFC35B6E27901278D15F000030900ABC4AE0D55F0000C0402AF02A81577F01000003A9C02BF0A2BF0000602045E01578D15F0000309022F00ABCE82F00001848055E25F0EA2F00006020157895C0ABBF0000808154E05502AFFE02000006528157E0457F0100C0408AC02BF0A2BF000060201578054D8117FD05000003A9C0AB045EFD0500000CA402AF1278F517000030900ABC4AE0D55F0000C0402AF00ABCE82F000018481178055EF41700000CA402AF1278D15F000030900ABC4AE0D55F0000C0402AF02A81577F01000003A9C02BF0A2BF0000602035900ABC022FFA0B00000652045E8117FD05000003A9C0AB045EFDC5EF03000003A9C0AB045EFD0500000CA402AF1278F517000030908EACC6C64641B37CEA401A788FF854EA2F000060201D062D2D2D1D9D9D9DC26619547B7BFB8FD3C0BBD9A7527F01000003E930C8E5729F5EB366CD2BBB76ED7A43E81CBB95DD08BB0D0D0D2FA475A54FA5FE02000006D2619286ACCBEAEBEBD7C7EEB4710CA91AF58A9FFB6661577F0100000329A0BF0000602005D05F0000309002E82F0000184801FD0500000CA480FE0200000652407F0100000329A0BF0000602005D05F0000309002FA8BFE0200808114D05F0000C0400AE82F0000602005F41700000CA400FA0B0000065200FD0500000329A0BF0000C070F8CAA2863F9E5B979B55EAF9B9B50D17CEAD6DBA386AFA976E4EDEBADD78773CDE63BB854DD3E73CD0705EF7FDF435E72E6E3AABBFD77BBBFABE5E6FB7DDF61FBFDFF7EB9A2EAE59D878735AD7F84D82C00B00003DDCB430F77751A583E66DBF97DF6E51C3D99FBFF15B4507D22F7C7FD51FCCADCD3D9586DE4BE7D4355D7B636DC33935B5B99F47204DEF571506DFC2D78B905C3464A76139FDFAD76B6A1B97F67C2F4D27C59F73EA1A270F14900181170080134CCDFD2DEFEFB94A9ABB370D96D5D9FD390B730B6EAC6D39ADCFD7D5E63E33FD4BB7141D48639575CE030D136B16E66E8AAF8D6D6F5BDAF4CEB85FF27DA4DB44402EFE5CE3869B16379F1EA1B7E8F375B9DA2C3803022F0000E4F50E8A69A8FCB762E171F6C2A60FF5D875B836F7AF1178F3F76325370DC6DDDB2D6E3AAB6BF7E207D2303A7F4E6DEE3B5D5FF3BD2C3C177BBD5859EEFD7A6FBFAFA6ABD3307E7BDCCEAF06177C6DBAEDBF77DF8F5DA96B9BE6F9CD82C00B0000DD6257E439B58DF7CD792077FE2082F1A26203691CB7DB751CEEDF642137026C7738ADCDCD2EF57AA5DE57EC061DABBCB14ADCFB6BF3E1378E0F2EB13A0C08BC000010BB0ED77C7551E31971DCED40DBC60A6CB18174EEFD0DFFBBE8C9A46A734DB1821BBB2E977ABD7EBF5F5DD36335754D97F7793C0DE87102AB388ED76F10045E0000E81B76EF6FFA48167463F7E1D8E5B8D4B671B2A838D6B7D8409A9D48EAA6850D7F9DEDBE1C8FD52C6CFAC640AF5722842F9DF340C3B97112ACD90B737FDE2B04576527AB8A95E3386ED86F12045E0000E89686C9BF8A1355F50C938D3F8A55D3DEBB1EBF7539A0860BE3B9FE06D2FC9999BB2E0F54B3A8E18262ABB3BD5FAF68E0ADCBCDAFA9CDBD917EFDB77BBEBFDC3F149E9979D6E2A677C52A720477BF511078010038D1836EFEE4520D17C61990FB04D1FC59959BBED1FBB958654D83656B5CAF773003697EFBBA5CF38DB5FFF947259FEF7ABDC1BCE758C58D80FEE5EFB59EDAFBB9B7CEE4DCB83476ABF6DB05811700000CA480FE0200000652407F0100C0400AA0BF0000602005D05F0000309002FA0B0000184801FD0500000CA480FE0200000652407F0100C0400AA0BF0000602005F417FD0500000329A0BF0000808114D05F0000C0400AE82F0000184801F41700000CA400FA0B00000652407F61AC254972D2B66DDB56AC5BB7EECDC6C6C6A4BEBE5E8D72353434242D2D2D2FA735D52712000CA480FEC23089B0DBDADA9A74767626870E1D526354BB77EF4E9A9B9B5F4DC3EF953E9500602005F4178641ACEC0ABB65137A0FD5D7D76FF6A904000329A0BF300C62376661B37C2A0DBC477C2A01C0400AE82F0C83388654D02CABC0EBEF0700184801FD85D10CBCAFBFD2916C5BBF34D9D47047BEE2763C26A40ABC00602005D05F2A36F0EEDBDB9E6CFCC5FCE4BF9FB8A547C563F19CA02AF002808114407FA9C8C0BB63D3CFFA84DDAC766E5A25A80ABC00602005D05F2A33F06E6EBAA764E08DE704558117000CA400FA4B4506DE8DF5B7950CBCF19CA02AF002808114407F117895C00B000652407FA15C026F9C95B954E08DE704558117000CA400FA4B4506DEAD6B17950CBCF19CA02AF002808114407FA9C8C0BBA77D43B2F1C96FF7DD9D397D2C9E1354055E00309002E82F151978A3B63FB5AC4FE08DC784548117000CA400FA4BE506DE830793ADBF7CB0EFEECCE963F19CA02AF002808114407FA9B8C0BB6F6F7BF29BB575258FE18DE7621B6155E005000329A0BFE82F9511780F1E4C3AB6E692677E7E6BC9B09B556C13DB5AED157801C0400AE82F9475E01D6855D76AAFC00B00065200FDA52203EF605675FB5BED155C055EA00C244972D2B66DDB56AC5BB7EECDC6C6C67C8351A35B0D0D0D494B4BCBCB694DF589349002FA0BE51178871A76B3125C055EA00C44D86D6D6D4D3A3B3B35D831ACDDBB7727CDCDCDAFA6E1F74A9F4A0329A0BF30F6815709BC8C6F3366CC786FDA8BAF4CAB2EADB6B43AA2371754DC6FABAAAAFA417575F5D4B4DEE7A75681626557D82D9BD07B286DF09B7D2A0DA480FE82C02BF0C2C84803EC65690F5E9506D8A3BD02EE80957E4D7D5A974F9A34E9243FC90A11BB316BAC65D5E08FF8541A4801FD058157E08561EFBB1F4BC3EABA630DB9256A7DFA5A97FAA96AF04A83379002E82FE621651E62CCC46A6C1A4EEF2AB6A23B6FDEBC64C58A15C9DAB56B93DFFEF6B7C98103079270F8F0E1FCFD75EBD6258F3DF658327FFEFC52C1B76EC68C19EFF4531E070DFEF5573A926DEB97269B1AEEC857DC8EC734650DDE400AA0BF08BCCA3C4439BAFAEAABFFACF7AAEE35D75C932C5DBA34E9E8E8488EC5F3CF3F9F2C59B22449036EEFD0FB4C7C1F3FED0A6EF0712DB98DBF98DFE7EC83F198EBCC69F0065200FD45E055E621CA4D1A743F3865CA94170BC3E95D77DD953F59EFF1D8B3674F72C71D77F40EBD3BD2FA809F7A8536F81D9B7E56F294FB3B37ADD2983578032980FE22F02AF3106523565C0BC36EACEAAE59B326397AF468325CE24A37F1BA42EF3868F09B9BEE291978E3398D5983379002E82F02AF320F510EBA8ED9EDDE8D390DBFC9962D5B929110C7F8F6DAC5F999C99327BFCB6FA1C21AFCC6FADB4A06DE784E63D6E00DA400FA8BC0ABCC439483384155E1CAEE4885DDC2D01BA1BAF044567E0B02AFD2E00DA480FE82C0ABCC430C776FFD58E1D9986337E6D110BB37F7BA5EAF4B165552838FB332970ABCF19CC6ACC11B4801F41781579987186B85BB32C709AA86F398DD81F43A91D5FAD8B5DA6FA4421AFCD6B58B4A06DE784E63D6E00DA400FA8BC0ABCC438CA5AAAAAACB0A77653EDEB3310FE5ECCD85C7F3A6E1FB72BF950A69F07BDA37241B9FFC76DFDD99D3C7E2398D5983379002E82F02AF320F31C67D75551636E33ABB63E191471E290CBCF57E2B15D4E0B73FB5AC4FE08DC734650DDE400AA0BF08BCCA3CC4589A3163C67B0B8FDDEDE8E81893C01BABCA8527B04ADFD3FBFC762AA1C11F3C986CFDE5837D77674E1F8BE734660D7E9CBAB86B2075D20140E0ADDC9FF39E74E09C25F09A87A85CB1529AD62706F8BB7E651632E7CD9B978CA5F9F3E71706DEA97E83651E78F7ED6D4F7EB3B6AEE431BCF15C6CA3396BF0E3CCC7D2DA9B565DD79F97F99100026F65FE9CBB6A4F5555D57502AF7988CAFD7B1CC137FD7BFCF112DBD465DBAD58B1624C03EF638F3DD61D78D3F7FB03BFC1720DBC070F261D5B73C9333FBFB564D8CD2AB6896DADF66AF0E3C4C569ED4E6B46C1FD08BD567A0181B772036F56BB8BADF80ABCE6212AEAEFF1EADE2BBEE9636DD9F36BD7AE1DD3C01BD7E52D78AF6D7E83651878075AD5B5DAABC18F63974E28BEA29B85602BBD80C05BD98372F78A6F61F01578CD4354DEDFE3C25D9DD3FB1DD9E3BFFDED6FC734F0B6B7B717BECF0EBFC1320CBC8359D5ED6FB557A3D6E02B54B61BF3A5C718860104DECA0BBCDD2BBEB1ABB3C06B1EA2A2FF1EAF2EBC7FF8F0E1310DBCF1FD0BDF8FDF601906DEA186DDAC346A0DBE024D9AF0D60AEE402716107A81D11AE0D42896C05B5EE533A98EA7CA81C05BE6815709BC2798EC18DDC15E1C3C0BBD8EE9058E2BF0FA298CE9FF5878BDAAAAEAF6499326BDB312E7A1F42D2753A64C19F4F6679D755672EEB9E79A87186F7F8FD7A77F8F2F4BFF1E9F54F8F8810307C6F70AEFCE9D3B3FBC72E5CA07162F5EBCF19BDFFCE6BE1B6EB8E1CDC26B215D7FFDF587BFFAD5AFEEB9FDF6DB5BEEBBEFBE2FCD9831E39D02AFA0A9C19FB0E24C7F4339363742F23EA11710782B6E50EE11742B751E8AC07BD145170D7AFB89132726175E78A17988F1F2F7B83BE8166CD37D0CEFF3CF3F3FFE8EE14D5FF7A4B6B6B6AFD5D6D676A48136B9EBAEBBF2A7837EFAE9A7F3DFF0E8D1A3DD6F60CF9E3DC9860D1B929FFEF4A7C9A2458B9234F01EBDE5965B7E3973E6CC0F0BBC4A833FA14C9A30B8DD984BB17B3320F056CEA0BCAFBABAFAAEDE41B79203EF69A79D56F2F9175F7C311F88A31E7FFCF1E41DEF784772E69967E66F47C5655BE235CC4354D8DFE3B6F4EFF1E58541B7609BF17B96E6E6E6E699F7DF7FFFBE59B366E5FFF27674741CD31BDABB776FFE2FD557BEF29523B367CF5E9BBEA90F08BC4A831FF7B2B07AF971BECEC5422F20F096F5CFB9E88A6E25CF43B1BB6684D5934F3E79C0ED0A03F2238F3CD27DFF89279E1078A9A4BFC77D56748B6CD37D1DDEE5CB978F8FEBF0C6AA6EFA1FF3CCCC9933931FFDE847C7BDAF76AC02C7AAEF35D75C73E4DA6BAF9D27F02A0D7EDCFAC484E13D06D7258B0081D73C346AD5D6D6960FABA79E7A6A8F503BD08A7061E08D45A233CE38C33CC478EAA957662173DEBC79631A78E7CF9F5F78E9A4A1ED49D8D1D1F181BABABACE9A9A9A61DF473B5E6FEEDCB907AEBFFEFA474E84E37B055E0DFE040CBB114EAF1CE6D775222B40E0350F8DEAF1BB4D4D4D835AA5FDD5AF7E95DF6EE7CE9DDD8FC5EED07FF9977F691E62DC4873DB7BD3BE7A240B9ACF3DF7DC9884DDCECECE38A1DCEF0A02EFFB8614766317E648CEB13BF24888FF5BF69DEF7C67FFB5D75EBBBABFA5730D5E69F01525DBFDF8CA117C7D27B202045EF3D088EFCEFCD0430F7587DFBBEFBE7BC0805C5757D7E7B169D3A69987186F7D75551634BFFFFDEF8F49E08D3D290AC26EFD31FF47C46ECCB1B21B6177A44F371DBB38FFE33FFEE36BD75C73CD120D5E69F0152FDB8D39763BFE5F694DEFFAF378147B1DBB370302AF79684457770B836A9CA0351E5BB66C59C9EDAFBAEAAAA28F3FFCF0C3E621C69538CE370B9B6986CBAFB68EA63839F2F4E9D30B57778FFD5C3171CC6EECC6FCDA6BAF8DCA9B8E503D7BF6ECD7AEBEFAEAAF69F04A83AFE8B09BEDC61CE1F45FE31FFAAE3F871A7AFB7B1D676F06045EF3D08884DD2BAEB8A2CFE3B1A214CF4D9A3429D9BF7F7FF7E3A79C724AF2A94F7DAAFBFEF6EDDB93F3CE3B2F1F8E63FBD6D656F310E3B1B7769FADF98E3BEEE871B59E9116DFAFF0D249C7BCA7704B4BCBF57182AAD1BEAE527CBF34F01E983C79F2591ABCD2E02B4E163EB3DD98A77785D4E438426F61D8CD6A5AAF6DB2DDA7EDDE0C08BCE6A1E3AA1D3B76E4AFA3BB72E5CA92DBAC5EBD3AFFEF51FC77C4B1BAB17D6363639FEDE2B8C6D86EC18205E621C6A5ABAEBAEAE2C26BF6AE59B366543263FC0FA4C2EF5B5D5D7D6C3360ECCAFCCFFFFCCFAFC7D998C7E8D4D2AFA4A1F7310D5E69F015655291D0592CAC1E4BE82DF6F54B4A7CBDDD9B0181D73CA4CC438C7E7FFD6E163CD30C970FA3237DDDDDA953A7FEAE20F0D61DF39B6E6B6BFB5A5C6777A48FDBEDEF78DE993367EE9A3265CA473478A5C157848F4F287D9DDDA186DE6309BB19BB370302AF794899871845B12B71E1AECD117AD7AE5D3B626177FAF4E96F1684DD67264F9EFCAE637ED30B162CE888EB858DA555AB56ED48FF037EA8C12B0DBEEC65BB13CF38C6F0DA5FE81D4AD8EDFD7E845E40E0350F29F310A3200DB97F96F6D9AD85A137766F1ECE637A63E5B8D7CA6EE4C50F1CF39BDDB973E787AFBFFEFAA4A3A3634C036F5C0269CA9429FF6FBC5D9B5783D7E0C7DBFFD43B867039D8D07B3C6137132BBDBB2738A6171078CD43CA3CC468F5D90F1486DEEC4456C77BF6E6381B73AF13540D3DEC86952B573E70EFBDF726E5E0EB5FFFFAFA38DD7525FC82E3BA4F697D4283D7E02BCD603FBB457C6C42E9DD98871A7A8723EC16865ED7E905045E8157998718255D2BBD6D85E1342E59B474E9D2635E508DA01C67452FBCF450B61BF390C36EA8ADADDDF4D8638F9545E07DF8E1879F19D241C863F40F6976C1E334A47F5C83D7E02B69081CCC67B748981C6837E6630DBDBF378C613763F76640E015789579885114C7F4A633E5FDBD426ABE6EBDF5D664F9F2E5F9637CE3EA3C870F1FCEE7BEF8B3BDBD3D7F8CEE4F7FFAD364FEFCF9B1B7EFEF8ABC46DD908ED92DF4CD6F7E735F5C54BB1CFCFAD7BF8E25F1B64A0A0D05B5BAD8AA9906AFC157EA67B748883C9E95D362A1F77F8639EC168673676F06BDCE402FF02AF310A3A8EB92456DC582EF106AFD315F7AA8941B6EB8E1CDB13E7E37F3F2CB2FBF9EFEC775546868E85E352B0C0F1ABC065FA99FDD2E1F1BC6F0582CF40E77D82D0CBD567A41E045E055E62146591CA29AF6E055691D39D6A0DB358F5E1EABC6C3F686E28C5AC37936ADE35529FF400DE217B63A7617D5E035F84AFDEC4E78FB3AB73386F1DBC76ECCBD5776FFA7EBF1E1361C2BD380C08BC06B1E8221983163C67BD399F273B15B72D7CA6F47AF9933EEB7A5DBFC200DB953274F9EFC2723F60F423919A625F0B2290DBEBC6ABC7DBE46AA3EF399CF6461F4C1616C37FDADF00EE63ABD43F1DDAED77FAF7F7640E045E055022F27A0325BE1DD370E5678F3679ACE96E1CBB5C1AF5CB93239FDF4D34B3EFFECB3CF265BB66CE9F3788487871F7E78C0D78FEDA64C99A2C157F06777C2F0EE163C986378873BF45AE10581178157998738D17DF9CB5F3E542EC7F0EEDAB56B63051FC3DB3B2C945D83FFC33FFCC3E4924B2E491E7FFCF1FC99D04E3DF5D4E41BDFF846FE7E048EB6B6B63EA1F557BFFA55D2D8D8980FAFD9760F3DF450F2939FFC247F7BE7CE9D2503EF45175DA4C157F067B757683C9ED05BEAD243C5CED23C5CA1378E45DE37C131BC20F022F02AF31027B6AF7DED6B2F95CB599AD3C0B5A602CFD2DCD6DF81D5E5D4E023503CFAE8A3F9DB115ECF38E38C1ECFC529C30BB78FD387C79FBB77EF4ED2FFBE1E8137FE8C20DCDFF73AEDB4D334F80AFEEC16389EEBDB0E749DDD81AED33B1493D2DA91D6541D1E045E045E651EE20477C71D773C592ED7E15DB060C1AA0ABA0E6F7FAB62651B783FFAD18F965CE16D6A6AEADE9D397B6CC78E1DF9DB9FFDEC67BB1F2BBC9D7D4D611D387020FFDCC9279FACC157F067B797A1EC1E3C50D89D3002A1D7D999018157E055E62178DB3DF7DCF3F9FBEEBBEF77E51078BFF8C52FAE8A415C831FB9C09BADE2F6B7C2BB7FFFFEEEC7366CD890BFFFA77FFAA7C9273FF9C9FCD7459D72CA29F9305CECFBC4AED1F1B511A823FC6AF0E3C6B184DEC186DDE10CBDC22E20F09A879479087A9A3163C63B67CE9C7978CF9E3D637D0DDE387E7777BC1F0D7E6C036FE1632B56ACE8BE7DFEF9E727D3A64DEB5EDD6D6D6DEDF7F8DD58FD8DDB1AFCB80CBD970D63D81D8ED01BEF6BA8BB5D03022F02AFC00BE3D9BC79F39A56AD5A35A681B7AEAEEEDFD27F9C7EA8C18FFD2ECD85DBC70AEFF6EDDBF3B79B9B9B8B86E162BB33C771BED97677DF7DB7063FBE44A8DC5D225C0E35EC1E4FE8CDC2AE955D40E0350F29F310F43573E6CC0F7FE10B5F381A61652C1C3D7A74477575F5FF9D3265CA4734F8910DBCD989A67AAFF02E59B2A4E8F6EF79CF7B92975E7A297F3B4E5C35D00A6F3C1EDB64F7E38468F1D8B265CB34F8F1177A8BADF44E3F8EB0DB5FE89D5662DB49135C7A081078CD43CA3C04039933674EF3589DBCEA9FFEE99F1E4EFF615AA1C18F5EF50EBCA502720C0CD9EDB814517F2BBCF1D815575CD1E7751E79E491EEC09C1D1FACC18F0BC5766F2E0CAB4309BBC7F23A1F9FF0D64AF3957E1580C06B1E52E621E8D7E4C993FFE4F39FFFFCA1E79F7F7E54C3EEB3CF3EDB9CFEA3B42FFDFE6769F0A357B16BF385175ED8EF367139A2C230BB65CB96FC757763B536EEC7CA6F3C1727AF9A387162B272E5CA92AFB57AF5EAFCD78CF5CF43831F91D0DBFBD8D908A7D3261CFFF574FB7B9D6CB76ABB310302AF794899876070A64C9932BBA6A6E68DD1DAB579FFFEFD9BD2EFB929FD47E9660D5E69F0151D7A47F3ECC8CEC60C08BCE621651E82A1B9F6DA6B97DD7EFBED231E7A8F1E3DFAFCCC993373E93F480F6AF04A83AF78A3B5E2EA6CCC80C06B1E52E62118BA4993269D9406D1C7BFF5AD6FBD3652A1375676D360DD14C7ED8EB7CB1069F01AFC091E7A47328C66AF6F65171078CD43CA3C04C7177AA74C99F2FDD9B367BF36DCC7F4C631BB5DBB313F38DEC3AE06AFC19F80466AF7E66C37662BBB80C06B1E52E621181E555555375C7DF5D5AF2F5FBE7CEFE1C3878FFBD2435D6763DE379E8FD9D5E03578863DF4C6D9983B2658D905045EF390320FC1708BB337575757FF9FE9D3A7BFB262C58AE7F6ECD973E45882EECB2FBFBCB1AEAEEEDFD2D7D812BB30A77F7E5083571AFCB8375CBB374F12760181D73CA4CC4330E2AAAAAA3E94D60FA64C99F2DA4D37DDF4F492254B9EFEAFFFFAAFE75E7CF1C5FD05F9765F04DCB6B6B6350B162C58F5C52F7E7155FA0FCEEE34E4FE28FDBA8F68F04A833FA11CEF4A6FF6F5AEB30B08BC15AEB1B1D11C523E75209D878EF854420971DCED55575D7571FA0FC977D38A134F6D4FEB48FCC3D2551D69B5A5559706E4CB4E84E374055E81970143EBA543F83A67630604DE71A2A5A5A5A3B3B3D32C5206D5DEDEFEE3741EDAEC530908BC022FC3177A8F25BC3A1B3320F08E33B95CEED36BD6AC7965D7AE5D6F9847C66E6537C26E4343C30B69D97B0A1078055E86D160AFD3EB6CCC80C03B4EA521EBB2F4DFE1F5B13B6DFC7BAC46BDE2E7BE59D805045E8197910BBDFD85D9491346E6924680C00B0008BC022F23AED4EECD9F98E06CCC80C00B0002AF1278C741E82D5CC9CD42F0543F1A40E00500815709BCE325F47E7782DD9801811700045E25F08E3397760DA44E500508BC0020F02A81D7400AA0BF0080C0AB045E0329A0BF000002AFC08B8114D05F00008157E0C5400AE82F0080C02BF0622005F41700107895C06B2005D05F0040E05502AF8114407F0100815709BC0652407F0100045E81170329A0BF000002AFC08B8114D05F0040E055022F0652407F018071A3B1B151D02C9F3A9006DE233E950652407F010086414B4B4B476767A7B05906D5DEDEFEE334F06EF6A9349002FA0B00300C72B9DCA7D7AC59F3CAAE5DBBDE103AC76E6537C26E4343C30B695DE953692005F417006098A421EBB2FAFAFAF5B13B6D1C43AA46BDE2E7BE59D8359002FA0B0000184801FD0500000CA480FE0200000652407F0100C0400AA0BF0000602005D05F0000309002FA0B0000184801FD0500000CA480FE02008081D4400AE82F0000184801F41700000CA480FEA2BF0000602005F4170000309002FA0B0000184801FD050000032980FE0200808114407F0100C0400AE82F0000602005F4170000309002FA0B0000184801FD050000032980FE0200808114407F0100C0400AE82F0000602005F4170000309002FA0B0000E3DFDC858D3FBCEDB6DB7EAFE873B50D17CEAD6DBA386AFA976E4EDEBADD78773CDEF3359AA6CF79A0E1BCEEFB75B9597317379DD5DFEBBD5D7D5FAFB7DB6EFB8FDFEFFB754D17D72C6CBC39AD6BFC1641E00500806241F2CED2CFBF15846F5AD470F6E76FFC56D181F40BDF5FF507736B734FA5A1F7D239754DD7DE58DB704E4D6DEEE71148D3FB5585C1B7F0F52224170DD969584EBFFEF59ADAC6A53DDF4BD349F1E79CBAC6C903056440E00500E00475636DCB69372D6E3EBD6651C30569B8FC4CDCEF6FFBD866FA976E293A90C62AEB9C071A26D62CCCDD14AF13DBDEB6B4E99D71BFBFD78B805CFCB9C60DF9F79686DEA2CFD7E56A4BAD4803022F000027B8390B730BDE0ABB4D57C78A6C1A58CF2D0CA0B317367DA8C7AEC3B5B97F8DC09BBF1F2BB9E9D7776FB7B8E9ACAEDD8B1F48C3E8FC39B5B9EF747DCDF7B2205DECF56E5A98FBBBDEAFF776E86DBA7A6E6DEEF6B89D5F0D2EF8DA74DB7FEFBE1FBB52D736CDF31B058117000026A441F2AF6AEA9A2E7F2B58E616753FBEB0F187114CE376EF15D4D8AED8401AC7ED761D87FB3759C88D00DB1D4E6B73B34BBD5EC9305ED75415ABBCB14ADCFB6BF3E1378E0F2EB13A5CCE92243969DBB66D2BD6AD5BF766636363525F5FAF46B91A1A1A9296969697D39AAA1308BC00008C335F5DD47846ACACBE1D7EDF3E7E37426404D6A22174616E41B18174EEFD0DFFBBE8C9A46A734DF17D62D7E552AFD7DFFB4C43EF635928EFF1786DE37D71DC711CC75B693FFB08BBADADAD4967676772E8D0213546B57BF7EEA4B9B9F9D534FC5EA92308BC00008CA7C05BD7F4C1C2FB35B58D3FC86EC749A12210F7FE9A787C6E6DEEDE6203697622A99B1636FC75B6FB723C56B3B0E91BA5DE43F67AC59E8B1355E577AFAECD3D357B61EECF7B85E0AAEC6455B1721CC70D57D2CF3E567685DDB209BD87EAEBEB37EB08022F0000E350AC92D6DCDFF2FEFE4E2C956D1721335654FB1B48F36766EEBA3C50FED8E022ABB3BD5FAF68E0ADCBCDAFA9CDBD917EFDB77B86DDDC3F149E9979D6E2A677C52A72CDFD4D1FA9949F79ECC62C6C964FA581F7884E20F00200300E755D3AA87EA055D258654DB76BFDCAA2863F1ECC409ADFBE2ED77C63ED7FFED140AF3798F719EF2F8E39FEF2F75A4FEDFDDC5B67726E5C1ABB5557C2CF3C8E211534CB2AF00A58022F000018484733F0BEFE4A47B26DFDD26453C31DF98ADBF198902AF0EA2F00006020ADD8C0BB6F6F7BB2F117F393FF7EE2961E158FC57382AAC0ABBF00008081B42203EF8E4D3FEB1376B3DAB96995A02AF0EA2F00006020ADCCC0BBB9E99E9281379E1354055EFD0500000CA415197837D6DF5632F0C67382AAC0ABBF0000808154E05502AFFE02000006D27209BC7156E65281379E1354055EFD0500000CA4151978B7AE5D5432F0C67382AAC0ABBF00008081B42203EF9EF60DC9C627BFDD7777E6F4B1784E501578F517000030905664E08DDAFED4B23E81371E1352055EFD0500000CA4951B780F1E4CB6FEF2C1BEBB33A78FC57382AAC0ABBF00008081B4E202EFBEBDEDC96FD6D6953C86379E8B6D845581577F01000003696504DE8307938EADB9E4999FDF5A32EC6615DBC4B6567B055EFD0500000CA4651D78075AD5B5DA2BF0EA2F00006020ADC8C03B9855DDFE567B055781577F01000003695906DEA186DDAC045781577F010000036959065E25F0A2BF00006020157895C0ABBF0000808154E05502AFFE02000006528157E0457F0100C040EAA720F00ABCE82F000018481178055EF41700000CA402AF1278F517000030900ABC4AE0D55F0000C0402AF02A81577F01000003A9C02BF0A2BF0000602045E01578D15F0000309022F00ABCE82F00001848055E25F0EA2F00006020157895C0ABBF000080817424545757D7A7F5098157E0457F0100C0403AEE7E2E51117CABAAAA3E2EF00ABCE82F00001848C755E02DA8D5C5567C055E8117FD0500000369A507DEEE15DFC2E02BF00ABCE82F00001848C745E02D5CF18D5D9D055E8117FD050080CA0D76AA9F1278CBAB7C26CBAF74590000A89CFF11B0BEAAAAEAB24993269D14DB8D65E07DE18517924B2EB9245FD3A64DCBD7E38F3F1E0123696D6DEDB1EA79DE79E725D75D775D9FED6EB8E1863EAFFBE4934FE69FDBBF7F7FF2C4134F746FFFA94F7D2A99316386155E0000807116787B04DDCC6806DEDDBB7727E9F7CF57165877EEDC997F2E6E3FF2C82345BF6EF5EAD5F9E7B76CD9D2E3F177BCE31DC9673FFBD93EDBC7B60B162CC807DE03070EF478FCEB5FFF7AF7FD975E7A29B9E8A28BF2EF25BEF705175C90FF59C5FD2C242F5BB62C39E59453045E000080320CBC6DD5D5D597F70EBA631178A32284BEFBDDEFCE07CAB81F2BB0112C4F3DF5D4FC9FCB972F4FCE3CF3CCA28137FE7B7AAFF0DE7CF3CD3DB65DB97265F76EDAF1FCBC79F3BA6F5F71C51545DF4F3C17EF23DBEEA1871ECAFF19DF2782F0E9A79F2EF00200009451E02DBAA23BD681372A564CA74E9DDA1D30376CD8903CFBECB3C9D6AD5B93175F7C31FF58ECEE7CAC2BBCF13AB1DD4F7EF2931EABB9713B5E23C274DC6E6A6AEAB3221C013ABBBD71E3C6FC9F8F3EFA68F7FBD9B16387C00B00005049CA25F09E73CE39F9E3748B05CCC106DEBD7BF7E65FABADAD2DF9E8473F9A0FAEEF79CF7BF2F70B8F1B8ED78A95E0575F7DB57BA578C99225495D5D5DFEF68A152BACF002000008BCC31378274E9C983FA9547F817730BB3447C88DE722CC3EF5D453C9DAB56BF3F7B33AF9E493F3E136DB7EDFBE7DF9D789135D65EF277B0FB1C21BCFC7CAB3C00B000020F00E580B172E4C4E3BEDB4A4B1B1B13BDCC69F77DE796777D8DCBE7DFB904E5A15DB4DE83ACB739CB02A8ED1CD1E8F5D9A8BBD9F0905BB3447F0CDC274ACEE666790167801000004DE929585D9381B7276F6E4C2C03B73E6CC7CA88DE3798FE72CCDD9F1BC7106E6C2505B2AF0C609B36217E8E6E6E6FCCA70B67DACF0BA2C11000080C03BE8B33417DE8FE01BE172D6AC59F9FBB7DF7E7BF735748F7597E6ECF8DC381E3856880BAFC11B8F4738CE6E47B87DEEB9E7F2B7CF3EFBEC7C188F809C5DA66842D731BCD9ED381196C00B000020F00E3ADC45D88C636D7BEF625C7826E52CF0F60ECB7179A39A9A9A92AF5F780DDE5215C7E81ECBF6022F000080C0AB045E000000815709BC00000002AFC00B000080C02BF002000008BC4AE0050000107895C00B000020F02A8117000040E015780100001078055E000000045E8117000040E055022F000080C0AB045E000000815709BC00000002AFC00B000080C02BF002000020F00ABC00000002AF1278010000045E25F002000008BC4AE00500001078055E000000045E8117000040E01534055E000000815709BC00000002AF1278010000045E25F002000008BC022F000000FD6A6C6C1434CBA70EA481F7884F250000C030686969E9E8ECEC1436CBA0DADBDB7F9C06DECD3E95000000C32097CB7D7ACD9A35AFECDAB5EB0DA173EC567623EC363434BC90D6953E95000000C3240D5997D5D7D7AF8FDD69E3185235EA153FF7CDC22E0000000000000000000000000000000000000000000000000000000000000000000040EAFF031786D177B856A6B50000000049454E44AE426082, 1);
INSERT INTO `act_ge_bytearray` VALUES ('2527', 2, 'var-formJson', NULL, 0xACED0005737200176A6176612E7574696C2E4C696E6B6564486173684D617034C04E5C106CC0FB0200015A000B6163636573734F72646572787200116A6176612E7574696C2E486173684D61700507DAC1C31660D103000246000A6C6F6164466163746F724900097468726573686F6C6478703F400000000000037708000000040000000274000A7769646765744C697374737200136A6176612E7574696C2E41727261794C6973747881D21D99C7619D03000149000473697A657870000000017704000000017371007E00003F4000000000000C7708000000100000000574000474797065740005696E70757474000469636F6E74000A746578742D6669656C6474000C666F726D4974656D466C6167737200116A6176612E6C616E672E426F6F6C65616ECD207280D59CFAEE0200015A000576616C75657870017400076F7074696F6E737371007E00003F40000000000030770800000040000000247400046E616D6574000C7661636174696F6E5F6461797400056C6162656C74000CE8AFB7E58187E5A4A9E695B074000A6C6162656C416C69676E74000071007E00077400047465787474000C64656661756C7456616C756571007E001574000B706C616365686F6C64657271007E001574000B636F6C756D6E5769647468740005323030707874000473697A6571007E001574000B6C6162656C48696464656E7371007E000C00740008726561646F6E6C7971007E001D74000864697361626C656471007E000D74000668696464656E71007E001D740009636C65617261626C6571007E000D74000C73686F7750617373776F726471007E001D740008726571756972656471007E001D74000C726571756972656448696E7471007E001574000A76616C69646174696F6E71007E001574000E76616C69646174696F6E48696E7471007E001574000B637573746F6D436C6173737371007E000400000000770400000000787400116C6162656C49636F6E506F736974696F6E7400047265617274000D73686F77576F72644C696D697471007E001D74000A70726566697849636F6E71007E001574000A73756666697849636F6E71007E001574000C617070656E64427574746F6E71007E001D740014617070656E64427574746F6E44697361626C656471007E001D74000A627574746F6E49636F6E74000E656C2D69636F6E2D7365617263687400096F6E4372656174656471007E00157400096F6E4D6F756E74656471007E00157400076F6E496E70757471007E00157400086F6E4368616E676571007E00157400076F6E466F63757371007E00157400066F6E426C757271007E001574000A6F6E56616C696461746571007E00157400136F6E417070656E64427574746F6E436C69636B71007E001574000B70726570656E645465787471007E001574000A617070656E645465787471007E00157800740002696474000A696E707574383437303578007874000A666F726D436F6E6669677371007E00003F400000000000187708000000200000000F7400096D6F64656C4E616D65740008666F726D446174617400077265664E616D6574000576466F726D74000972756C65734E616D6574000572756C657374000A6C6162656C5769647468737200116A6176612E6C616E672E496E746567657212E2A0A4F781873802000149000576616C7565787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B02000078700000005074000D6C6162656C506F736974696F6E7400046C65667471007E001B71007E001571007E00147400106C6162656C2D6C6566742D616C69676E740007637373436F646571007E001571007E002771007E001574000966756E6374696F6E7371007E001574000A6C61796F757454797065740002504374000D6F6E466F726D4372656174656471007E001574000D6F6E466F726D4D6F756E74656471007E00157400106F6E466F726D446174614368616E676571007E001574000E6F6E466F726D56616C696461746571007E001578007800, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('2529', 2, 'hist.var-formJson', NULL, 0xACED0005737200176A6176612E7574696C2E4C696E6B6564486173684D617034C04E5C106CC0FB0200015A000B6163636573734F72646572787200116A6176612E7574696C2E486173684D61700507DAC1C31660D103000246000A6C6F6164466163746F724900097468726573686F6C6478703F400000000000037708000000040000000274000A7769646765744C697374737200136A6176612E7574696C2E41727261794C6973747881D21D99C7619D03000149000473697A657870000000017704000000017371007E00003F4000000000000C7708000000100000000574000474797065740005696E70757474000469636F6E74000A746578742D6669656C6474000C666F726D4974656D466C6167737200116A6176612E6C616E672E426F6F6C65616ECD207280D59CFAEE0200015A000576616C75657870017400076F7074696F6E737371007E00003F40000000000030770800000040000000247400046E616D6574000C7661636174696F6E5F6461797400056C6162656C74000CE8AFB7E58187E5A4A9E695B074000A6C6162656C416C69676E74000071007E00077400047465787474000C64656661756C7456616C756571007E001574000B706C616365686F6C64657271007E001574000B636F6C756D6E5769647468740005323030707874000473697A6571007E001574000B6C6162656C48696464656E7371007E000C00740008726561646F6E6C7971007E001D74000864697361626C656471007E000D74000668696464656E71007E001D740009636C65617261626C6571007E000D74000C73686F7750617373776F726471007E001D740008726571756972656471007E001D74000C726571756972656448696E7471007E001574000A76616C69646174696F6E71007E001574000E76616C69646174696F6E48696E7471007E001574000B637573746F6D436C6173737371007E000400000000770400000000787400116C6162656C49636F6E506F736974696F6E7400047265617274000D73686F77576F72644C696D697471007E001D74000A70726566697849636F6E71007E001574000A73756666697849636F6E71007E001574000C617070656E64427574746F6E71007E001D740014617070656E64427574746F6E44697361626C656471007E001D74000A627574746F6E49636F6E74000E656C2D69636F6E2D7365617263687400096F6E4372656174656471007E00157400096F6E4D6F756E74656471007E00157400076F6E496E70757471007E00157400086F6E4368616E676571007E00157400076F6E466F63757371007E00157400066F6E426C757271007E001574000A6F6E56616C696461746571007E00157400136F6E417070656E64427574746F6E436C69636B71007E001574000B70726570656E645465787471007E001574000A617070656E645465787471007E00157800740002696474000A696E707574383437303578007874000A666F726D436F6E6669677371007E00003F400000000000187708000000200000000F7400096D6F64656C4E616D65740008666F726D446174617400077265664E616D6574000576466F726D74000972756C65734E616D6574000572756C657374000A6C6162656C5769647468737200116A6176612E6C616E672E496E746567657212E2A0A4F781873802000149000576616C7565787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B02000078700000005074000D6C6162656C506F736974696F6E7400046C65667471007E001B71007E001571007E00147400106C6162656C2D6C6566742D616C69676E740007637373436F646571007E001571007E002771007E001574000966756E6374696F6E7371007E001574000A6C61796F757454797065740002504374000D6F6E466F726D4372656174656471007E001574000D6F6E466F726D4D6F756E74656471007E00157400106F6E466F726D446174614368616E676571007E001574000E6F6E466F726D56616C696461746571007E001578007800, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('2551', 1, '请假申请.bpmn', '2550', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C2220786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E63652220786D6C6E733A62706D6E64693D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F44492220786D6C6E733A6F6D6764633D22687474703A2F2F7777772E6F6D672E6F72672F737065632F44442F32303130303532342F44432220786D6C6E733A666C6F7761626C653D22687474703A2F2F666C6F7761626C652E6F72672F62706D6E2220786D6C6E733A64693D22687474703A2F2F7777772E6F6D672E6F72672F737065632F44442F32303130303532342F44492220786D6C6E733A7873643D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D6122207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D22666C6F775F756472737564656322206E616D653D22E8AFB7E58187E794B3E8AFB7223E0A202020203C73746172744576656E742069643D224576656E745F306E626436657322206E616D653D22E5BC80E5A78B223E0A2020202020203C6F7574676F696E673E466C6F775F303968766B62733C2F6F7574676F696E673E0A202020203C2F73746172744576656E743E0A202020203C757365725461736B2069643D2241637469766974795F306F663368636F22206E616D653D22E794B3E8AFB7E4BABA223E0A2020202020203C696E636F6D696E673E466C6F775F303968766B62733C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F317071356963653C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F303968766B62732220736F757263655265663D224576656E745F306E626436657322207461726765745265663D2241637469766974795F306F663368636F22202F3E0A202020203C6578636C7573697665476174657761792069643D22476174657761795F31646B777A696E22206E616D653D22E8AFB7E58187E5A4A9E695B0E588A4E696AD223E0A2020202020203C696E636F6D696E673E466C6F775F317071356963653C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F3162746679386A3C2F6F7574676F696E673E0A2020202020203C6F7574676F696E673E466C6F775F317132376B35673C2F6F7574676F696E673E0A202020203C2F6578636C7573697665476174657761793E0A202020203C73657175656E6365466C6F772069643D22466C6F775F317071356963652220736F757263655265663D2241637469766974795F306F663368636F22207461726765745265663D22476174657761795F31646B777A696E22202F3E0A202020203C757365725461736B2069643D2241637469766974795F3038647079766522206E616D653D22E891A3E4BA8BE995BF2220666C6F7761626C653A61737369676E65653D2231322220666C6F7761626C653A75736572547970653D2261737369676E65652220666C6F7761626C653A64617461547970653D226669786564223E0A2020202020203C696E636F6D696E673E466C6F775F3162746679386A3C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F3037786F6A61673C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F3162746679386A22206E616D653D22E5A4A7E4BA8EE7AD89E4BA8E33E5A4A92220736F757263655265663D22476174657761795F31646B777A696E22207461726765745265663D2241637469766974795F30386470797665223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B207661636174696F6E5F646179202667743B20273327207D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C757365725461736B2069643D2241637469766974795F3133786431667122206E616D653D22E9A1B9E79BAEE7BB8FE790862220666C6F7761626C653A61737369676E65653D2231302220666C6F7761626C653A75736572547970653D2261737369676E65652220666C6F7761626C653A64617461547970653D226669786564223E0A2020202020203C696E636F6D696E673E466C6F775F317132376B35673C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F30687263616B653C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F317132376B356722206E616D653D22E5B08FE4BA8EE7AD89E4BA8E33E5A4A92220736F757263655265663D22476174657761795F31646B777A696E22207461726765745265663D2241637469766974795F31337864316671223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B207661636174696F6E5F64617920266C743B3D20273327207D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C757365725461736B2069643D2241637469766974795F3134333766766522206E616D653D22E4BABAE58A9B223E0A2020202020203C696E636F6D696E673E466C6F775F30687263616B653C2F696E636F6D696E673E0A2020202020203C696E636F6D696E673E466C6F775F3037786F6A61673C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F306674386C30773C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F30687263616B652220736F757263655265663D2241637469766974795F3133786431667122207461726765745265663D2241637469766974795F3134333766766522202F3E0A202020203C656E644576656E742069643D224576656E745F307A6A726E657222206E616D653D22E7BB93E69D9F223E0A2020202020203C696E636F6D696E673E466C6F775F306674386C30773C2F696E636F6D696E673E0A202020203C2F656E644576656E743E0A202020203C73657175656E6365466C6F772069643D22466C6F775F306674386C30772220736F757263655265663D2241637469766974795F3134333766766522207461726765745265663D224576656E745F307A6A726E657222202F3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F3037786F6A61672220736F757263655265663D2241637469766974795F3038647079766522207461726765745265663D2241637469766974795F3134333766766522202F3E0A20203C2F70726F636573733E0A20203C62706D6E64693A42504D4E4469616772616D2069643D2242504D4E4469616772616D5F666C6F77223E0A202020203C62706D6E64693A42504D4E506C616E652069643D2242504D4E506C616E655F666C6F77222062706D6E456C656D656E743D22666C6F775F7564727375646563223E0A2020202020203C62706D6E64693A42504D4E53686170652069643D224576656E745F306E62643665735F6469222062706D6E456C656D656E743D224576656E745F306E6264366573223E0A20202020202020203C6F6D6764633A426F756E647320783D222D3331382220793D223532222077696474683D22333622206865696768743D22333622202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D222D3331312220793D223935222077696474683D22323322206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F306F663368636F5F6469222062706D6E456C656D656E743D2241637469766974795F306F663368636F223E0A20202020202020203C6F6D6764633A426F756E647320783D222D3233302220793D223330222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D22476174657761795F31646B777A696E5F6469222062706D6E456C656D656E743D22476174657761795F31646B777A696E222069734D61726B657256697369626C653D2274727565223E0A20202020202020203C6F6D6764633A426F756E647320783D222D35352220793D223435222077696474683D22353022206865696768743D22353022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D2231372220793D223630222077696474683D22363722206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F303864707976655F6469222062706D6E456C656D656E743D2241637469766974795F30386470797665223E0A20202020202020203C6F6D6764633A426F756E647320783D2235302220793D222D313130222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F313378643166715F6469222062706D6E456C656D656E743D2241637469766974795F31337864316671223E0A20202020202020203C6F6D6764633A426F756E647320783D2235302220793D22313430222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F313433376676655F6469222062706D6E456C656D656E743D2241637469766974795F31343337667665223E0A20202020202020203C6F6D6764633A426F756E647320783D223335302220793D223130222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D224576656E745F307A6A726E65725F6469222062706D6E456C656D656E743D224576656E745F307A6A726E6572223E0A20202020202020203C6F6D6764633A426F756E647320783D223539322220793D223332222077696474683D22333622206865696768743D22333622202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D223539392220793D223735222077696474683D22323322206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F303968766B62735F6469222062706D6E456C656D656E743D22466C6F775F303968766B6273223E0A20202020202020203C64693A776179706F696E7420783D222D3238322220793D22373022202F3E0A20202020202020203C64693A776179706F696E7420783D222D3233302220793D22373022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F317071356963655F6469222062706D6E456C656D656E743D22466C6F775F31707135696365223E0A20202020202020203C64693A776179706F696E7420783D222D3133302220793D22373022202F3E0A20202020202020203C64693A776179706F696E7420783D222D35352220793D22373022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F3162746679386A5F6469222062706D6E456C656D656E743D22466C6F775F3162746679386A223E0A20202020202020203C64693A776179706F696E7420783D222D33302220793D22343522202F3E0A20202020202020203C64693A776179706F696E7420783D222D33302220793D222D373022202F3E0A20202020202020203C64693A776179706F696E7420783D2235302220793D222D373022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D222D34362220793D222D3135222077696474683D22363222206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F317132376B35675F6469222062706D6E456C656D656E743D22466C6F775F317132376B3567223E0A20202020202020203C64693A776179706F696E7420783D222D33302220793D22393522202F3E0A20202020202020203C64693A776179706F696E7420783D222D33302220793D2231383022202F3E0A20202020202020203C64693A776179706F696E7420783D2235302220793D2231383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D222D34362220793D22313335222077696474683D22363222206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F30687263616B655F6469222062706D6E456C656D656E743D22466C6F775F30687263616B65223E0A20202020202020203C64693A776179706F696E7420783D223135302220793D2231383022202F3E0A20202020202020203C64693A776179706F696E7420783D223235302220793D2231383022202F3E0A20202020202020203C64693A776179706F696E7420783D223235302220793D22353022202F3E0A20202020202020203C64693A776179706F696E7420783D223335302220793D22353022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F306674386C30775F6469222062706D6E456C656D656E743D22466C6F775F306674386C3077223E0A20202020202020203C64693A776179706F696E7420783D223435302220793D22353022202F3E0A20202020202020203C64693A776179706F696E7420783D223539322220793D22353022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F3037786F6A61675F6469222062706D6E456C656D656E743D22466C6F775F3037786F6A6167223E0A20202020202020203C64693A776179706F696E7420783D223135302220793D222D373022202F3E0A20202020202020203C64693A776179706F696E7420783D223235302220793D222D373022202F3E0A20202020202020203C64693A776179706F696E7420783D223235302220793D22353022202F3E0A20202020202020203C64693A776179706F696E7420783D223335302220793D22353022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A202020203C2F62706D6E64693A42504D4E506C616E653E0A20203C2F62706D6E64693A42504D4E4469616772616D3E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('2552', 1, '请假申请.flow_udrsudec.png', '2550', 0x89504E470D0A1A0A0000000D49484452000003BC00000154080600000007CB30F100002B7D4944415478DAEDDD0B6C9DF57D37F0BC131D656BD7A21565D58628AF10AA5045ABAE88A2952D4374B095ADD0125C8790A4017A49217128342A6D5A2EEBB894056227655533C252469BE52D298D585A6C1FC7B652670DAA584848D6BC24D0C49838E40D1042AEF4799FDFC18F39B6CFB11DC797739CCF47FA29E7F2F8F8609FFCF2FBF27F2E132600509192243969DBB66D2BD6AD5BF766636363525F5FAF46B91A1A1A9296969697D39AEA13090000304C22ECB6B6B6269D9D9DC9A14387D418D5EEDDBB93E6E6E657D3F07BA54F250000C03088955D61B76C42EFA1FAFAFACD3E95000000C32076631636CBA7D2C07BC4A71200006018C431A482665905DEC4A7120000601403EFEBAF7424DBD62F4D3635DC91AFB81D8F09A9022F000040C506DE7D7BDB938DBF989FFCF713B7F4A8782C9E1354055E0000808A0CBC3B36FDAC4FD8CD6AE7A65582AAC00B00005099817773D33D25036F3C27A80ABC00000015197837D6DF5632F0C67382AAC00B000020F02A81170000A05C026F9C95B954E08DE7045581170000A02203EFD6B58B4A06DE784E5015780100002A32F0EE69DF906C7CF2DB7D77674E1F8BE7045581170000A022036FD4F6A796F509BCF198902AF0020000546EE03D7830D9FACB07FBEECE9C3E16CF09AA022F000040C505DE7D7BDB93DFACAD2B790C6F3C17DB08AB022F0000406504DE8307938EADB9E4999FDF5A32EC6615DBC4B6567B055E000080B20EBC03ADEA5AED15780100002A32F00E6655B7BFD55EC155E005000028CBC03BD4B09B95E02AF00200009465E055022F000080C0AB045E000000815709BC00000002AFC00B000080C02BF002000020F00ABC00000002AF1278010000045E25F002000008BC4AE00500001078055E000000045E81170000008157E0050000107895C00B000020F02A811700006024545757D7A7F5098157E005000018573EF7B9CF2551117CABAAAA3E2EF00ABC000000E32AF016D4EA622BBE02AFC00B000050E981B77BC5B730F80ABC022F0000C0B808BC852BBEB1ABB3C02BF0020000951BEC543F25F09657F94C965FE9B200008C69E0F55338A6FF11B0BEAAAAEAB24993269D14DB9563E04DDF56F2E8A38F76DF5EBE7CF9805FF3F8E38F27679F7DF6A05EFB81071EE8BEFFEAABAFE61F5BB16285155EF41700000CA4151A787B04DD4C3904DE175F7C31B9E8A28BF215C13502E855575D55F47673737372E0C081E4FCF3CFCFD7B469D3F2CFBDFFFDEFCF57DC8E7AE8A187F2DBEFDCB9B3DFC01BF73FF8C10FDAA519FD05000003690506DEB6EAEAEACB7B07DD720ABC51FBF7EF4F5A5B5B93279E78221F42EFBCF3CEE4DE7BEFCDDF8E8A50DC7BFBAD5BB726975C72499FC01BABB5A5426CBCD6DAB56BBB577667CF9EED185EF41700000CA415F67329BAA25B8E8177C78E1DF9E09A85D7A889132726679C7146F7FD6C8577E3C68DDD5F17C1F6DDEF7E779FC0FBBEF7BD2FB9E28A2B4A06DE952B57E6FF7CEAA9A79CB40AFD05000003E978552E2BBCB19BF2D34F3F9DFCFDDFFF7D9FC0FBC94F7E3299356B569FAF39FDF4D3F3D53BF09E7BEEB93D02EFF6EDDB93BFFDDBBFED0ECDF17CDC8EDDA1B35DA2B35DA07BAF240BBCFA8B9F020000065281F7B8AB70C5B630F0C663D75D775DD1DDA0B3DB1162A3B2135845788D109D85E9ECF684AE5D9A7FFDEB5F275BB66CB1C28BFE0200808154E02D9FC09BADD846153B69D5FCF9F3939A9A9A3EBB40F73E6955DC5EBC78B1C08BFE0200808154E01DD98A70FAC20B2FE46F9F73CE39C95FFCC55FE46FC763719C6FE1EECF517182AB628177A06378B3C0BB67CF9EFCFDD8655AE0457F0100C0402AF08E583DF9E493C9D4A9538B9EB42A8269EF5D900B77558E6BF566D7D28DE0FCECB3CF960CBCFFF22FFF927CE8431FCA07DF7DFBF675AF069F75D6593D82B5C08BFE0200808154E03DAE8A4B0445A88DDFE58C1933BA576CCF3CF3CCEEC09B9D5939AEC3DBFB6B972D5B967F2E2E6334D0F78AED2EB8E0823E8FC72A729C34CB0A2FFA0B000006528177D8AFC35B6E27901278D15F000030900ABC4AE0D55F0000C0402AF02A81577F01000003A9C02BF0A2BF0000602045E01578D15F0000309022F00ABCE82F00001848055E25F0EA2F00006020157895C0ABBF0000808154E05502AFFE02000006528157E0457F0100C0408AC02BF0A2BF000060201578054D8117FD05000003A9C0AB045EFD0500000CA402AF1278F517000030900ABC4AE0D55F0000C0402AF00ABCE82F000018481178055EF41700000CA402AF1278D15F000030900ABC4AE0D55F0000C0402AF02A81577F01000003A9C02BF0A2BF0000602035900ABC022FFA0B00000652045E8117FD05000003A9C0AB045EFDC5EF03000003A9C0AB045EFD0500000CA402AF1278F517000030908EACC6C64641B37CEA401A788FF854EA2F000060201D062D2D2D1D9D9D9DC26619547B7BFB8FD3C0BBD9A7527F01000003E930C8E5729F5EB366CD2BBB76ED7A43E81CBB95DD08BB0D0D0D2FA475A54FA5FE02000006D2619286ACCBEAEBEBD7C7EEB4710CA91AF58A9FFB6661577F0100000329A0BF0000602005D05F0000309002E82F0000184801FD0500000CA480FE0200000652407F0100000329A0BF0000602005D05F0000309002FA8BFE0200808114D05F0000C0400AE82F0000602005F41700000CA400FA0B0000065200FD0500000329A0BF0000C070F8CAA2863F9E5B979B55EAF9B9B50D17CEAD6DBA386AFA976E4EDEBADD78773CDE63BB854DD3E73CD0705EF7FDF435E72E6E3AABBFD77BBBFABE5E6FB7DDF61FBFDFF7EB9A2EAE59D878735AD7F84D82C00B00003DDCB430F77751A583E66DBF97DF6E51C3D99FBFF15B4507D22F7C7FD51FCCADCD3D9586DE4BE7D4355D7B636DC33935B5B99F47204DEF571506DFC2D78B905C3464A76139FDFAD76B6A1B97F67C2F4D27C59F73EA1A270F14900181170080134CCDFD2DEFEFB94A9ABB370D96D5D9FD390B730B6EAC6D39ADCFD7D5E63E33FD4BB7141D48639575CE030D136B16E66E8AAF8D6D6F5BDAF4CEB85FF27DA4DB44402EFE5CE3869B16379F1EA1B7E8F375B9DA2C3803022F0000E4F50E8A69A8FCB762E171F6C2A60FF5D875B836F7AF1178F3F76325370DC6DDDB2D6E3AAB6BF7E207D2303A7F4E6DEE3B5D5FF3BD2C3C177BBD5859EEFD7A6FBFAFA6ABD3307E7BDCCEAF06177C6DBAEDBF77DF8F5DA96B9BE6F9CD82C00B0000DD6257E439B58DF7CD792077FE2082F1A26203691CB7DB751CEEDF642137026C7738ADCDCD2EF57AA5DE57EC061DABBCB14ADCFB6BF3E1378E0F2EB13A0C08BC000010BB0ED77C7551E31971DCED40DBC60A6CB18174EEFD0DFFBBE8C9A46A734DB1821BBB2E977ABD7EBF5F5DD36335754D97F7793C0DE87102AB388ED76F10045E0000E81B76EF6FFA48167463F7E1D8E5B8D4B671B2A838D6B7D8409A9D48EAA6850D7F9DEDBE1C8FD52C6CFAC640AF5722842F9DF340C3B97112ACD90B737FDE2B04576527AB8A95E3386ED86F12045E0000E89686C9BF8A1355F50C938D3F8A55D3DEBB1EBF7539A0860BE3B9FE06D2FC9999BB2E0F54B3A8E18262ABB3BD5FAF68E0ADCBCDAFA9CDBD917EFDB77BBEBFDC3F149E9979D6E2A677C52A720477BF511078010038D1836EFEE4520D17C61990FB04D1FC59959BBED1FBB958654D83656B5CAF773003697EFBBA5CF38DB5FFF947259FEF7ABDC1BCE758C58D80FEE5EFB59EDAFBB9B7CEE4DCB83476ABF6DB05811700000CA480FE0200000652407F0100C0400AA0BF0000602005D05F0000309002FA0B0000184801FD0500000CA480FE0200000652407F0100C0400AA0BF0000602005F417FD0500000329A0BF0000808114D05F0000C0400AE82F0000184801F41700000CA400FA0B00000652407F61AC254972D2B66DDB56AC5BB7EECDC6C6C6A4BEBE5E8D72353434242D2D2D2FA735D52712000CA480FEC23089B0DBDADA9A74767626870E1D526354BB77EF4E9A9B9B5F4DC3EF953E9500602005F4178641ACEC0ABB65137A0FD5D7D76FF6A904000329A0BF300C62376661B37C2A0DBC477C2A01C0400AE82F0C83388654D02CABC0EBEF0700184801FD85D10CBCAFBFD2916C5BBF34D9D47047BEE2763C26A40ABC00602005D05F2A36F0EEDBDB9E6CFCC5FCE4BF9FB8A547C563F19CA02AF002808114407FA9C8C0BB63D3CFFA84DDAC766E5A25A80ABC00602005D05F2A33F06E6EBAA764E08DE704558117000CA400FA4B4506DE8DF5B7950CBCF19CA02AF002808114407F117895C00B000652407FA15C026F9C95B954E08DE704558117000CA400FA4B4506DEAD6B17950CBCF19CA02AF002808114407FA9C8C0BBA77D43B2F1C96FF7DD9D397D2C9E1354055E00309002E82F151978A3B63FB5AC4FE08DC784548117000CA400FA4BE506DE830793ADBF7CB0EFEECCE963F19CA02AF002808114407FA9B8C0BB6F6F7BF29BB575258FE18DE7621B6155E005000329A0BFE82F9511780F1E4C3AB6E692677E7E6BC9B09B556C13DB5AED157801C0400AE82F9475E01D6855D76AAFC00B00065200FDA52203EF605675FB5BED155C055EA00C244972D2B66DDB56AC5BB7EECDC6C6C67C8351A35B0D0D0D494B4BCBCB694DF589349002FA0BE51178871A76B3125C055EA00C44D86D6D6D4D3A3B3B35D831ACDDBB7727CDCDCDAFA6E1F74A9F4A0329A0BF30F6815709BC8C6F3366CC786FDA8BAF4CAB2EADB6B43AA2371754DC6FABAAAAFA417575F5D4B4DEE7A75681626557D82D9BD07B286DF09B7D2A0DA480FE82C02BF0C2C84803EC65690F5E9506D8A3BD02EE80957E4D7D5A974F9A34E9243FC90A11BB316BAC65D5E08FF8541A4801FD058157E08561EFBB1F4BC3EABA630DB9256A7DFA5A97FAA96AF04A83379002E82FE621651E62CCC46A6C1A4EEF2AB6A23B6FDEBC64C58A15C9DAB56B93DFFEF6B7C98103079270F8F0E1FCFD75EBD6258F3DF658327FFEFC52C1B76EC68C19EFF4531E070DFEF5573A926DEB97269B1AEEC857DC8EC734650DDE400AA0BF08BCCA3C4439BAFAEAABFFACF7AAEE35D75C932C5DBA34E9E8E8488EC5F3CF3F9F2C59B22449036EEFD0FB4C7C1F3FED0A6EF0712DB98DBF98DFE7EC83F198EBCC69F0065200FD45E055E621CA4D1A743F3865CA94170BC3E95D77DD953F59EFF1D8B3674F72C71D77F40EBD3BD2FA809F7A8536F81D9B7E56F294FB3B37ADD2983578032980FE22F02AF3106523565C0BC36EACEAAE59B326397AF468325CE24A37F1BA42EF3868F09B9BEE291978E3398D5983379002E82F02AF320F510EBA8ED9EDDE8D390DBFC9962D5B929110C7F8F6DAC5F999C99327BFCB6FA1C21AFCC6FADB4A06DE784E63D6E00DA400FA8BC0ABCC439483384155E1CAEE4885DDC2D01BA1BAF044567E0B02AFD2E00DA480FE82C0ABCC430C776FFD58E1D9986337E6D110BB37F7BA5EAF4B165552838FB332970ABCF19CC6ACC11B4801F41781579987186B85BB32C709AA86F398DD81F43A91D5FAD8B5DA6FA4421AFCD6B58B4A06DE784E63D6E00DA400FA8BC0ABCC438CA5AAAAAACB0A77653EDEB3310FE5ECCD85C7F3A6E1FB72BF950A69F07BDA37241B9FFC76DFDD99D3C7E2398D5983379002E82F02AF320F31C67D75551636E33ABB63E191471E290CBCF57E2B15D4E0B73FB5AC4FE08DC734650DDE400AA0BF08BCCA3CC4589A3163C67B0B8FDDEDE8E81893C01BABCA8527B04ADFD3FBFC762AA1C11F3C986CFDE5837D77674E1F8BE734660D7E9CBAB86B2075D20140E0ADDC9FF39E74E09C25F09A87A85CB1529AD62706F8BB7E651632E7CD9B978CA5F9F3E71706DEA97E83651E78F7ED6D4F7EB3B6AEE431BCF15C6CA3396BF0E3CCC7D2DA9B565DD79F97F99100026F65FE9CBB6A4F5555D57502AF7988CAFD7B1CC137FD7BFCF112DBD465DBAD58B1624C03EF638F3DD61D78D3F7FB03BFC1720DBC070F261D5B73C9333FBFB564D8CD2AB6896DADF66AF0E3C4C569ED4E6B46C1FD08BD567A0181B772036F56BB8BADF80ABCE6212AEAEFF1EADE2BBEE9636DD9F36BD7AE1DD3C01BD7E52D78AF6D7E83651878075AD5B5DAABC18F63974E28BEA29B85602BBD80C05BD98372F78A6F61F01578CD4354DEDFE3C25D9DD3FB1DD9E3BFFDED6FC734F0B6B7B717BECF0EBFC1320CBC8359D5ED6FB557A3D6E02B54B61BF3A5C718860104DECA0BBCDD2BBEB1ABB3C06B1EA2A2FF1EAF2EBC7FF8F0E1310DBCF1FD0BDF8FDF601906DEA186DDAC346A0DBE024D9AF0D60AEE402716107A81D11AE0D42896C05B5EE533A98EA7CA81C05BE6815709BC2798EC18DDC15E1C3C0BBD8EE9058E2BF0FA298CE9FF5878BDAAAAEAF6499326BDB312E7A1F42D2753A64C19F4F6679D755672EEB9E79A87186F7F8FD7A77F8F2F4BFF1E9F54F8F8810307C6F70AEFCE9D3B3FBC72E5CA07162F5EBCF19BDFFCE6BE1B6EB8E1CDC26B215D7FFDF587BFFAD5AFEEB9FDF6DB5BEEBBEFBE2FCD9831E39D02AFA0A9C19FB0E24C7F4339363742F23EA11710782B6E50EE11742B751E8AC07BD145170D7AFB89132726175E78A17988F1F2F7B83BE8166CD37D0CEFF3CF3F3FFE8EE14D5FF7A4B6B6B6AFD5D6D676A48136B9EBAEBBF2A7837EFAE9A7F3DFF0E8D1A3DD6F60CF9E3DC9860D1B929FFEF4A7C9A2458B9234F01EBDE5965B7E3973E6CC0F0BBC4A833FA14C9A30B8DD984BB17B3320F056CEA0BCAFBABAFAAEDE41B79203EF69A79D56F2F9175F7C311F88A31E7FFCF1E41DEF784772E69967E66F47C5655BE235CC4354D8DFE3B6F4EFF1E58541B7609BF17B96E6E6E6E699F7DF7FFFBE59B366E5FFF27674741CD31BDABB776FFE2FD557BEF29523B367CF5E9BBEA90F08BC4A831FF7B2B07AF971BECEC5422F20F096F5CFB9E88A6E25CF43B1BB6684D5934F3E79C0ED0A03F2238F3CD27DFF89279E1078A9A4BFC77D56748B6CD37D1DDEE5CB978F8FEBF0C6AA6EFA1FF3CCCC9933931FFDE847C7BDAF76AC02C7AAEF35D75C73E4DA6BAF9D27F02A0D7EDCFAC484E13D06D7258B0081D73C346AD5D6D6960FABA79E7A6A8F503BD08A7061E08D45A233CE38C33CC478EAA957662173DEBC79631A78E7CF9F5F78E9A4A1ED49D8D1D1F181BABABACE9A9A9A61DF473B5E6FEEDCB907AEBFFEFA474E84E37B055E0DFE040CBB114EAF1CE6D775222B40E0350F8DEAF1BB4D4D4D835AA5FDD5AF7E95DF6EE7CE9DDD8FC5EED07FF9977F691E62DC4873DB7BD3BE7A240B9ACF3DF7DC9884DDCECECE38A1DCEF0A02EFFB8614766317E648CEB13BF24888FF5BF69DEF7C67FFB5D75EBBBABFA5730D5E69F01525DBFDF8CA117C7D27B202045EF3D088EFCEFCD0430F7587DFBBEFBE7BC0805C5757D7E7B169D3A69987186F7D75551634BFFFFDEF8F49E08D3D290AC26EFD31FF47C46ECCB1B21B6177A44F371DBB38FFE33FFEE36BD75C73CD120D5E69F0152FDB8D39763BFE5F694DEFFAF378147B1DBB370302AF79684457770B836A9CA0351E5BB66C59C9EDAFBAEAAAA28F3FFCF0C3E621C69538CE370B9B6986CBAFB68EA63839F2F4E9D30B57778FFD5C3171CC6EECC6FCDA6BAF8DCA9B8E503D7BF6ECD7AEBEFAEAAF69F04A83AFE8B09BEDC61CE1F45FE31FFAAE3F871A7AFB7B1D676F06045EF3D08884DD2BAEB8A2CFE3B1A214CF4D9A3429D9BF7F7FF7E3A79C724AF2A94F7DAAFBFEF6EDDB93F3CE3B2F1F8E63FBD6D656F310E3B1B7769FADF98E3BEEE871B59E9116DFAFF0D249C7BCA7704B4BCBF57182AAD1BEAE527CBF34F01E983C79F2591ABCD2E02B4E163EB3DD98A77785D4E438426F61D8CD6A5AAF6DB2DDA7EDDE0C08BCE6A1E3AA1D3B76E4AFA3BB72E5CA92DBAC5EBD3AFFEF51FC77C4B1BAB17D6363639FEDE2B8C6D86EC18205E621C6A5ABAEBAEAE2C26BF6AE59B366543263FC0FA4C2EF5B5D5D7D6C3360ECCAFCCFFFFCCFAFC7D998C7E8D4D2AFA4A1F7310D5E69F015655291D0592CAC1E4BE82DF6F54B4A7CBDDD9B0181D73CA4CC438C7E7FFD6E163CD30C970FA3237DDDDDA953A7FEAE20F0D61DF39B6E6B6BFB5A5C6777A48FDBEDEF78DE993367EE9A3265CA473478A5C157848F4F287D9DDDA186DE6309BB19BB370302AF794899871845B12B71E1AECD117AD7AE5D3B626177FAF4E96F1684DD67264F9EFCAE637ED30B162CE888EB858DA555AB56ED48FF037EA8C12B0DBEEC65BB13CF38C6F0DA5FE81D4AD8EDFD7E845E40E0350F29F310A3200DB97F96F6D9AD85A137766F1ECE637A63E5B8D7CA6EE4C50F1CF39BDDB973E787AFBFFEFAA4A3A3634C036F5C0269CA9429FF6FBC5D9B5783D7E0C7DBFFD43B867039D8D07B3C6137132BBDBB2738A6171078CD43CA3CC468F5D90F1486DEEC4456C77BF6E6381B73AF13540D3DEC86952B573E70EFBDF726E5E0EB5FFFFAFA38DD7525FC82E3BA4F697D4283D7E02BCD603FBB457C6C42E9DD98871A7A8723EC16865ED7E905045E8157998718255D2BBD6D85E1342E59B474E9D2635E508DA01C67452FBCF450B61BF390C36EA8ADADDDF4D8638F9545E07DF8E1879F19D241C863F40F6976C1E334A47F5C83D7E02B69081CCC67B748981C6837E6630DBDBF378C613763F76640E015789579885114C7F4A633E5FDBD426ABE6EBDF5D664F9F2E5F9637CE3EA3C870F1FCEE7BEF8B3BDBD3D7F8CEE4F7FFAD364FEFCF9B1B7EFEF8ABC46DD908ED92DF4CD6F7E735F5C54BB1CFCFAD7BF8E25F1B64A0A0D05B5BAD8AA9906AFC157EA67B748883C9E95D362A1F77F8639EC168673676F06BDCE402FF02AF310A3A8EB92456DC582EF106AFD315F7AA8941B6EB8E1CDB13E7E37F3F2CB2FBF9EFEC775546868E85E352B0C0F1ABC065FA99FDD2E1F1BC6F0582CF40E77D82D0CBD567A41E045E055E62146591CA29AF6E055691D39D6A0DB358F5E1EABC6C3F686E28C5AC37936ADE35529FF400DE217B63A7617D5E035F84AFDEC4E78FB3AB73386F1DBC76ECCBD5776FFA7EBF1E1361C2BD380C08BC06B1E8221983163C67BD399F273B15B72D7CA6F47AF9933EEB7A5DBFC200DB953274F9EFC2723F60F423919A625F0B2290DBEBC6ABC7DBE46AA3EF399CF6461F4C1616C37FDADF00EE63ABD43F1DDAED77FAF7F7640E045E055022F27A0325BE1DD370E5678F3679ACE96E1CBB5C1AF5CB93239FDF4D34B3EFFECB3CF265BB66CE9F3788487871F7E78C0D78FEDA64C99A2C157F06777C2F0EE163C986378873BF45AE10581178157998738D17DF9CB5F3E542EC7F0EEDAB56B63051FC3DB3B2C945D83FFC33FFCC3E4924B2E491E7FFCF1FC99D04E3DF5D4E41BDFF846FE7E048EB6B6B63EA1F557BFFA55D2D8D8980FAFD9760F3DF450F2939FFC247F7BE7CE9D2503EF45175DA4C157F067B757683C9ED05BEAD243C5CED23C5CA1378E45DE37C131BC20F022F02AF31027B6AF7DED6B2F95CB599AD3C0B5A602CFD2DCD6DF81D5E5D4E023503CFAE8A3F9DB115ECF38E38C1ECFC529C30BB78FD387C79FBB77EF4ED2FFBE1E8137FE8C20DCDFF73AEDB4D334F80AFEEC16389EEBDB0E749DDD81AED33B1493D2DA91D6541D1E045E045E651EE20477C71D773C592ED7E15DB060C1AA0ABA0E6F7FAB62651B783FFAD18F965CE16D6A6AEADE9D397B6CC78E1DF9DB9FFDEC67BB1F2BBC9D7D4D611D387020FFDCC9279FACC157F067B797A1EC1E3C50D89D3002A1D7D999018157E055E62178DB3DF7DCF3F9FBEEBBEF77E51078BFF8C52FAE8A415C831FB9C09BADE2F6B7C2BB7FFFFEEEC7366CD890BFFFA77FFAA7C9273FF9C9FCD7459D72CA29F9305CECFBC4AED1F1B511A823FC6AF0E3C6B184DEC186DDE10CBDC22E20F09A879479087A9A3163C63B67CE9C7978CF9E3D637D0DDE387E7777BC1F0D7E6C036FE1632B56ACE8BE7DFEF9E727D3A64DEB5EDD6D6D6DEDF7F8DD58FD8DDB1AFCB80CBD970D63D81D8ED01BEF6BA8BB5D03022F02AFC00BE3D9BC79F39A56AD5A35A681B7AEAEEEDFD27F9C7EA8C18FFD2ECD85DBC70AEFF6EDDBF3B79B9B9B8B86E162BB33C771BED97677DF7DB7063FBE44A8DC5D225C0E35EC1E4FE8CDC2AE955D40E0350F29F310F43573E6CC0F7FE10B5F381A61652C1C3D7A74477575F5FF9D3265CA4734F8910DBCD989A67AAFF02E59B2A4E8F6EF79CF7B92975E7A297F3B4E5C35D00A6F3C1EDB64F7E38468F1D8B265CB34F8F1177A8BADF44E3F8EB0DB5FE89D5662DB49135C7A081078CD43CA3C04039933674EF3589DBCEA9FFEE99F1E4EFF615AA1C18F5EF50EBCA502720C0CD9EDB814517F2BBCF1D815575CD1E7751E79E491EEC09C1D1FACC18F0BC5766F2E0CAB4309BBC7F23A1F9FF0D64AF3957E1580C06B1E52E621E8D7E4C993FFE4F39FFFFCA1E79F7F7E54C3EEB3CF3EDB9CFEA3B42FFDFE6769F0A357B16BF385175ED8EF367139A2C230BB65CB96FC757763B536EEC7CA6F3C1727AF9A387162B272E5CA92AFB57AF5EAFCD78CF5CF43831F91D0DBFBD8D908A7D3261CFFF574FB7B9D6CB76ABB310302AF794899876070A64C9932BBA6A6E68DD1DAB579FFFEFD9BD2EFB929FD47E9660D5E69F0151D7A47F3ECC8CEC60C08BCE621651E82A1B9F6DA6B97DD7EFBED231E7A8F1E3DFAFCCC993373E93F480F6AF04A83AF78A3B5E2EA6CCC80C06B1E52E62118BA4993269D9406D1C7BFF5AD6FBD3652A1375676D360DD14C7ED8EB7CB1069F01AFC091E7A47328C66AF6F65171078CD43CA3C04C7177AA74C99F2FDD9B367BF36DCC7F4C631BB5DBB313F38DEC3AE06AFC19F80466AF7E66C37662BBB80C06B1E52E621181E555555375C7DF5D5AF2F5FBE7CEFE1C3878FFBD2435D6763DE379E8FD9D5E03578863DF4C6D9983B2658D905045EF390320FC1708BB337575757FF9FE9D3A7BFB262C58AE7F6ECD973E45882EECB2FBFBCB1AEAEEEDFD2D7D812BB30A77F7E5083571AFCB8375CBB374F12760181D73CA4CC4330E2AAAAAA3E94D60FA64C99F2DA4D37DDF4F492254B9EFEAFFFFAAFE75E7CF1C5FD05F9765F04DCB6B6B6350B162C58F5C52F7E7155FA0FCEEE34E4FE28FDBA8F68F04A833FA11CEF4A6FF6F5AEB30B08BC15AEB1B1D11C523E75209D878EF854420971DCED55575D7571FA0FC977D38A134F6D4FEB48FCC3D2551D69B5A5559706E4CB4E84E374055E81970143EBA543F83A67630604DE71A2A5A5A5A3B3B3D32C5206D5DEDEFEE3741EDAEC530908BC022FC3177A8F25BC3A1B3320F08E33B95CEED36BD6AC7965D7AE5D6F9847C66E6537C26E4343C30B69D97B0A1078055E86D160AFD3EB6CCC80C03B4EA521EBB2F4DFE1F5B13B6DFC7BAC46BDE2E7BE59D805045E8197910BBDFD85D9491346E6924680C00B0008BC022F23AED4EECD9F98E06CCC80C00B0002AF1278C741E82D5CC9CD42F0543F1A40E00500815709BCE325F47E7782DD9801811700045E25F08E3397760DA44E500508BC0020F02A81D7400AA0BF0080C0AB045E0329A0BF000002AFC08B8114D05F00008157E0C5400AE82F0080C02BF0622005F41700107895C06B2005D05F0040E05502AF8114407F0100815709BC0652407F0100045E81170329A0BF000002AFC08B8114D05F0040E055022F0652407F018071A3B1B151D02C9F3A9006DE233E950652407F010086414B4B4B476767A7B05906D5DEDEFEE334F06EF6A9349002FA0B00300C72B9DCA7D7AC59F3CAAE5DBBDE103AC76E6537C26E4343C30B695DE953692005F417006098A421EBB2FAFAFAF5B13B6D1C43AA46BDE2E7BE59D8359002FA0B0000184801FD0500000CA480FE0200000652407F0100C0400AA0BF0000602005D05F0000309002FA0B0000184801FD0500000CA480FE02008081D4400AE82F0000184801F41700000CA480FEA2BF0000602005F4170000309002FA0B0000184801FD050000032980FE0200808114407F0100C0400AE82F0000602005F4170000309002FA0B0000184801FD050000032980FE0200808114407F0100C0400AE82F0000602005F4170000309002FA0B0000E3DFDC858D3FBCEDB6DB7EAFE873B50D17CEAD6DBA386AFA976E4EDEBADD78773CDEF3359AA6CF79A0E1BCEEFB75B9597317379DD5DFEBBD5D7D5FAFB7DB6EFB8FDFEFFB754D17D72C6CBC39AD6BFC1641E00500806241F2CED2CFBF15846F5AD470F6E76FFC56D181F40BDF5FF507736B734FA5A1F7D239754DD7DE58DB704E4D6DEEE71148D3FB5585C1B7F0F52224170DD969584EBFFEF59ADAC6A53DDF4BD349F1E79CBAC6C903056440E00500E00475636DCB69372D6E3EBD6651C30569B8FC4CDCEF6FFBD866FA976E293A90C62AEB9C071A26D62CCCDD14AF13DBDEB6B4E99D71BFBFD78B805CFCB9C60DF9F79686DEA2CFD7E56A4BAD4803022F000027B8390B730BDE0ABB4D57C78A6C1A58CF2D0CA0B317367DA8C7AEC3B5B97F8DC09BBF1F2BB9E9D7776FB7B8E9ACAEDD8B1F48C3E8FC39B5B9EF747DCDF7B2205DECF56E5A98FBBBDEAFF776E86DBA7A6E6DEEF6B89D5F0D2EF8DA74DB7FEFBE1FBB52D736CDF31B058117000026A441F2AF6AEA9A2E7F2B58E616753FBEB0F187114CE376EF15D4D8AED8401AC7ED761D87FB3759C88D00DB1D4E6B73B34BBD5EC9305ED75415ABBCB14ADCFB6BF3E1378E0F2EB13A5CCE92243969DBB66D2BD6AD5BF766636363525F5FAF46B91A1A1A9296969697D39AAA1308BC00008C335F5DD47846ACACBE1D7EDF3E7E37426404D6A22174616E41B18174EEFD0DFFBBE8C9A46A734DF17D62D7E552AFD7DFFB4C43EF635928EFF1786DE37D71DC711CC75B693FFB08BBADADAD4967676772E8D0213546B57BF7EEA4B9B9F9D534FC5EA92308BC00008CA7C05BD7F4C1C2FB35B58D3FC86EC749A12210F7FE9A787C6E6DEEDE6203697622A99B1636FC75B6FB723C56B3B0E91BA5DE43F67AC59E8B1355E577AFAECD3D357B61EECF7B85E0AAEC6455B1721CC70D57D2CF3E567685DDB209BD87EAEBEB37EB08022F0000E350AC92D6DCDFF2FEFE4E2C956D1721335654FB1B48F36766EEBA3C50FED8E022ABB3BD5FAF68E0ADCBCDAFA9CDBD917EFDB77B86DDDC3F149E9979D6E2A677C52A72CDFD4D1FA9949F79ECC62C6C964FA581F7884E20F00200300E755D3AA87EA055D258654DB76BFDCAA2863F1ECC409ADFBE2ED77C63ED7FFED140AF3798F719EF2F8E39FEF2F75A4FEDFDDC5B67726E5C1ABB5557C2CF3C8E211534CB2AF00A58022F000018484733F0BEFE4A47B26DFDD26453C31DF98ADBF198902AF0EA2F00006020ADD8C0BB6F6F7BB2F117F393FF7EE2961E158FC57382AAC0ABBF00008081B42203EF8E4D3FEB1376B3DAB96995A02AF0EA2F00006020ADCCC0BBB9E99E9281379E1354055EFD0500000CA415197837D6DF5632F0C67382AAC0ABBF0000808154E05502AFFE02000006D27209BC7156E65281379E1354055EFD0500000CA4151978B7AE5D5432F0C67382AAC0ABBF00008081B42203EF9EF60DC9C627BFDD7777E6F4B1784E501578F517000030905664E08DDAFED4B23E81371E1352055EFD0500000CA4951B780F1E4CB6FEF2C1BEBB33A78FC57382AAC0ABBF00008081B4E202EFBEBDEDC96FD6D6953C86379E8B6D845581577F01000003696504DE8307938EADB9E4999FDF5A32EC6615DBC4B6567B055EFD0500000CA4651D78075AD5B5DA2BF0EA2F00006020ADC8C03B9855DDFE567B055781577F01000003695906DEA186DDAC045781577F010000036959065E25F0A2BF00006020157895C0ABBF0000808154E05502AFFE02000006528157E0457F0100C040EAA720F00ABCE82F000018481178055EF41700000CA402AF1278F517000030900ABC4AE0D55F0000C0402AF02A81577F01000003A9C02BF0A2BF0000602045E01578D15F0000309022F00ABCE82F00001848055E25F0EA2F00006020157895C0ABBF000080817424545757D7A7F5098157E0457F0100C0403AEE7E2E51117CABAAAA3E2EF00ABCE82F00001848C755E02DA8D5C5567C055E8117FD0500000369A507DEEE15DFC2E02BF00ABCE82F00001848C745E02D5CF18D5D9D055E8117FD050080CA0D76AA9F1278CBAB7C26CBAF74590000A89CFF11B0BEAAAAEAB24993269D14DB8D65E07DE18517924B2EB9245FD3A64DCBD7E38F3F1E0123696D6DEDB1EA79DE79E725D75D775D9FED6EB8E1863EAFFBE4934FE69FDBBF7F7FF2C4134F746FFFA94F7D2A99316386155E0000807116787B04DDCC6806DEDDBB7727E9F7CF57165877EEDC997F2E6E3FF2C82345BF6EF5EAD5F9E7B76CD9D2E3F177BCE31DC9673FFBD93EDBC7B60B162CC807DE03070EF478FCEB5FFF7AF7FD975E7A29B9E8A28BF2EF25BEF705175C90FF59C5FD2C242F5BB62C39E59453045E000080320CBC6DD5D5D597F70EBA631178A32284BEFBDDEFCE07CAB81F2BB0112C4F3DF5D4FC9FCB972F4FCE3CF3CCA28137FE7B7AAFF0DE7CF3CD3DB65DB97265F76EDAF1FCBC79F3BA6F5F71C51545DF4F3C17EF23DBEEA1871ECAFF19DF2782F0E9A79F2EF00200009451E02DBAA23BD681372A564CA74E9DDA1D30376CD8903CFBECB3C9D6AD5B93175F7C31FF58ECEE7CAC2BBCF13AB1DD4F7EF2931EABB9713B5E23C274DC6E6A6AEAB3221C013ABBBD71E3C6FC9F8F3EFA68F7FBD9B16387C00B00005049CA25F09E73CE39F9E3748B05CCC106DEBD7BF7E65FABADAD2DF9E8473F9A0FAEEF79CF7BF2F70B8F1B8ED78A95E0575F7DB57BA578C99225495D5D5DFEF68A152BACF002000008BCC31378274E9C983FA9547F817730BB3447C88DE722CC3EF5D453C9DAB56BF3F7B33AF9E493F3E136DB7EDFBE7DF9D789135D65EF277B0FB1C21BCFC7CAB3C00B000020F00E580B172E4C4E3BEDB4A4B1B1B13BDCC69F77DE796777D8DCBE7DFB904E5A15DB4DE83ACB739CB02A8ED1CD1E8F5D9A8BBD9F0905BB3447F0CDC274ACEE666790167801000004DE929585D9381B7276F6E4C2C03B73E6CC7CA88DE3798FE72CCDD9F1BC7106E6C2505B2AF0C609B36217E8E6E6E6FCCA70B67DACF0BA2C11000080C03BE8B33417DE8FE01BE172D6AC59F9FBB7DF7E7BF735748F7597E6ECF8DC381E3856880BAFC11B8F4738CE6E47B87DEEB9E7F2B7CF3EFBEC7C188F809C5DA66842D731BCD9ED381196C00B000020F00E3ADC45D88C636D7BEF625C7826E52CF0F60ECB7179A39A9A9A92AF5F780DDE5215C7E81ECBF6022F000080C0AB045E000000815709BC00000002AFC00B000080C02BF002000008BC4AE0050000107895C00B000020F02A8117000040E015780100001078055E000000045E8117000040E055022F000080C0AB045E000000815709BC00000002AFC00B000080C02BF002000020F00ABC00000002AF1278010000045E25F002000008BC4AE00500001078055E000000045E8117000040E01534055E000000815709BC00000002AF1278010000045E25F002000008BC022F000000FD6A6C6C1434CBA70EA481F7884F250000C030686969E9E8ECEC1436CBA0DADBDB7F9C06DECD3E95000000C32097CB7D7ACD9A35AFECDAB5EB0DA173EC567623EC363434BC90D6953E95000000C3240D5997D5D7D7AF8FDD69E3185235EA153FF7CDC22E0000000000000000000000000000000000000000000000000000000000000000000040EAFF031786D177B856A6B50000000049454E44AE426082, 1);
INSERT INTO `act_ge_bytearray` VALUES ('2556', 1, 'var-formJson', NULL, 0xACED0005737200176A6176612E7574696C2E4C696E6B6564486173684D617034C04E5C106CC0FB0200015A000B6163636573734F72646572787200116A6176612E7574696C2E486173684D61700507DAC1C31660D103000246000A6C6F6164466163746F724900097468726573686F6C6478703F400000000000037708000000040000000274000A7769646765744C697374737200136A6176612E7574696C2E41727261794C6973747881D21D99C7619D03000149000473697A657870000000017704000000017371007E00003F4000000000000C7708000000100000000574000474797065740005696E70757474000469636F6E74000A746578742D6669656C6474000C666F726D4974656D466C6167737200116A6176612E6C616E672E426F6F6C65616ECD207280D59CFAEE0200015A000576616C75657870017400076F7074696F6E737371007E00003F40000000000030770800000040000000297400046E616D6574000C7661636174696F6E5F6461797400056C6162656C74000CE8AFB7E58187E5A4A9E695B074000A6C6162656C416C69676E74000071007E00077400047465787474000C64656661756C7456616C756571007E001574000B706C616365686F6C64657271007E001574000B636F6C756D6E5769647468740005323030707874000473697A6571007E001574000A6C6162656C57696474687074000B6C6162656C48696464656E7371007E000C00740008726561646F6E6C7971007E001E74000864697361626C656471007E001E74000668696464656E71007E001E740009636C65617261626C6571007E000D74000C73686F7750617373776F726471007E001E740008726571756972656471007E001E74000C726571756972656448696E7471007E001574000A76616C69646174696F6E71007E001574000E76616C69646174696F6E48696E7471007E001574000B637573746F6D436C6173737371007E0004000000007704000000007874000E6C6162656C49636F6E436C617373707400116C6162656C49636F6E506F736974696F6E7400047265617274000C6C6162656C546F6F6C746970707400096D696E4C656E677468707400096D61784C656E6774687074000D73686F77576F72644C696D697471007E001E74000A70726566697849636F6E71007E001574000A73756666697849636F6E71007E001574000C617070656E64427574746F6E71007E001E740014617070656E64427574746F6E44697361626C656471007E001E74000A627574746F6E49636F6E74000E656C2D69636F6E2D7365617263687400096F6E4372656174656471007E00157400096F6E4D6F756E74656471007E00157400076F6E496E70757471007E00157400086F6E4368616E676571007E00157400076F6E466F63757371007E00157400066F6E426C757271007E001574000A6F6E56616C696461746571007E00157400136F6E417070656E64427574746F6E436C69636B71007E001574000B70726570656E645465787471007E001574000A617070656E645465787471007E00157800740002696474000A696E707574383437303578007874000A666F726D436F6E6669677371007E00003F400000000000187708000000200000000F7400096D6F64656C4E616D65740008666F726D446174617400077265664E616D6574000576466F726D74000972756C65734E616D6574000572756C657371007E001C737200116A6176612E6C616E672E496E746567657212E2A0A4F781873802000149000576616C7565787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B02000078700000005074000D6C6162656C506F736974696F6E7400046C65667471007E001B71007E001571007E00147400106C6162656C2D6C6566742D616C69676E740007637373436F646571007E001571007E002871007E001574000966756E6374696F6E7371007E001574000A6C61796F757454797065740002504374000D6F6E466F726D4372656174656471007E001574000D6F6E466F726D4D6F756E74656471007E00157400106F6E466F726D446174614368616E676571007E001574000E6F6E466F726D56616C696461746571007E001578007800, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('2558', 1, 'hist.var-formJson', NULL, 0xACED0005737200176A6176612E7574696C2E4C696E6B6564486173684D617034C04E5C106CC0FB0200015A000B6163636573734F72646572787200116A6176612E7574696C2E486173684D61700507DAC1C31660D103000246000A6C6F6164466163746F724900097468726573686F6C6478703F400000000000037708000000040000000274000A7769646765744C697374737200136A6176612E7574696C2E41727261794C6973747881D21D99C7619D03000149000473697A657870000000017704000000017371007E00003F4000000000000C7708000000100000000574000474797065740005696E70757474000469636F6E74000A746578742D6669656C6474000C666F726D4974656D466C6167737200116A6176612E6C616E672E426F6F6C65616ECD207280D59CFAEE0200015A000576616C75657870017400076F7074696F6E737371007E00003F40000000000030770800000040000000297400046E616D6574000C7661636174696F6E5F6461797400056C6162656C74000CE8AFB7E58187E5A4A9E695B074000A6C6162656C416C69676E74000071007E00077400047465787474000C64656661756C7456616C756571007E001574000B706C616365686F6C64657271007E001574000B636F6C756D6E5769647468740005323030707874000473697A6571007E001574000A6C6162656C57696474687074000B6C6162656C48696464656E7371007E000C00740008726561646F6E6C7971007E001E74000864697361626C656471007E001E74000668696464656E71007E001E740009636C65617261626C6571007E000D74000C73686F7750617373776F726471007E001E740008726571756972656471007E001E74000C726571756972656448696E7471007E001574000A76616C69646174696F6E71007E001574000E76616C69646174696F6E48696E7471007E001574000B637573746F6D436C6173737371007E0004000000007704000000007874000E6C6162656C49636F6E436C617373707400116C6162656C49636F6E506F736974696F6E7400047265617274000C6C6162656C546F6F6C746970707400096D696E4C656E677468707400096D61784C656E6774687074000D73686F77576F72644C696D697471007E001E74000A70726566697849636F6E71007E001574000A73756666697849636F6E71007E001574000C617070656E64427574746F6E71007E001E740014617070656E64427574746F6E44697361626C656471007E001E74000A627574746F6E49636F6E74000E656C2D69636F6E2D7365617263687400096F6E4372656174656471007E00157400096F6E4D6F756E74656471007E00157400076F6E496E70757471007E00157400086F6E4368616E676571007E00157400076F6E466F63757371007E00157400066F6E426C757271007E001574000A6F6E56616C696461746571007E00157400136F6E417070656E64427574746F6E436C69636B71007E001574000B70726570656E645465787471007E001574000A617070656E645465787471007E00157800740002696474000A696E707574383437303578007874000A666F726D436F6E6669677371007E00003F400000000000187708000000200000000F7400096D6F64656C4E616D65740008666F726D446174617400077265664E616D6574000576466F726D74000972756C65734E616D6574000572756C657371007E001C737200116A6176612E6C616E672E496E746567657212E2A0A4F781873802000149000576616C7565787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B02000078700000005074000D6C6162656C506F736974696F6E7400046C65667471007E001B71007E001571007E00147400106C6162656C2D6C6566742D616C69676E740007637373436F646571007E001571007E002871007E001574000966756E6374696F6E7371007E001574000A6C61796F757454797065740002504374000D6F6E466F726D4372656174656471007E001574000D6F6E466F726D4D6F756E74656471007E00157400106F6E466F726D446174614368616E676571007E001574000E6F6E466F726D56616C696461746571007E001578007800, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('5002', 1, 'flow_mmjzmuzc.bpmn', '5001', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C2220786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E63652220786D6C6E733A62706D6E64693D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F44492220786D6C6E733A6F6D6764633D22687474703A2F2F7777772E6F6D672E6F72672F737065632F44442F32303130303532342F44432220786D6C6E733A64693D22687474703A2F2F7777772E6F6D672E6F72672F737065632F44442F32303130303532342F44492220786D6C6E733A7873643D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D6122207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D22666C6F775F393731676275327322206E616D653D22666C6F775F6D6D6A7A6D757A63223E0A202020203C73746172744576656E742069643D224576656E745F30716675336F6122206E616D653D22E5BC80E5A78B223E0A2020202020203C6F7574676F696E673E466C6F775F306F71627836313C2F6F7574676F696E673E0A202020203C2F73746172744576656E743E0A202020203C757365725461736B2069643D2241637469766974795F31316A32317A7922206E616D653D22E794B3E8AFB7E4BABA223E0A2020202020203C696E636F6D696E673E466C6F775F306F71627836313C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F316D786C6537353C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F306F71627836312220736F757263655265663D224576656E745F30716675336F6122207461726765745265663D2241637469766974795F31316A32317A7922202F3E0A202020203C6578636C7573697665476174657761792069643D22476174657761795F3139716E74746B223E0A2020202020203C696E636F6D696E673E466C6F775F316D786C6537353C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F317268396C7A353C2F6F7574676F696E673E0A2020202020203C6F7574676F696E673E466C6F775F307637313572303C2F6F7574676F696E673E0A202020203C2F6578636C7573697665476174657761793E0A202020203C73657175656E6365466C6F772069643D22466C6F775F316D786C6537352220736F757263655265663D2241637469766974795F31316A32317A7922207461726765745265663D22476174657761795F3139716E74746B22202F3E0A202020203C757365725461736B2069643D2241637469766974795F31706B3567643422206E616D653D22E983A8E997A8E4B8BBE7AEA1223E0A2020202020203C696E636F6D696E673E466C6F775F317268396C7A353C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F3166636A776C6A3C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F317268396C7A352220736F757263655265663D22476174657761795F3139716E74746B22207461726765745265663D2241637469766974795F31706B3567643422202F3E0A202020203C757365725461736B2069643D2241637469766974795F3062653969706C22206E616D653D22E7BB8FE79086223E0A2020202020203C696E636F6D696E673E466C6F775F307637313572303C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F31377532356F793C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F307637313572302220736F757263655265663D22476174657761795F3139716E74746B22207461726765745265663D2241637469766974795F3062653969706C22202F3E0A202020203C757365725461736B2069643D2241637469766974795F3033616375746622206E616D653D22E4BABAE4BA8B223E0A2020202020203C696E636F6D696E673E466C6F775F31377532356F793C2F696E636F6D696E673E0A2020202020203C696E636F6D696E673E466C6F775F3166636A776C6A3C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F31706A3265736D3C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F31377532356F792220736F757263655265663D2241637469766974795F3062653969706C22207461726765745265663D2241637469766974795F3033616375746622202F3E0A202020203C656E644576656E742069643D224576656E745F30746E707A6F7922206E616D653D22E7BB93E69D9F223E0A2020202020203C696E636F6D696E673E466C6F775F31706A3265736D3C2F696E636F6D696E673E0A202020203C2F656E644576656E743E0A202020203C73657175656E6365466C6F772069643D22466C6F775F31706A3265736D2220736F757263655265663D2241637469766974795F3033616375746622207461726765745265663D224576656E745F30746E707A6F7922202F3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F3166636A776C6A2220736F757263655265663D2241637469766974795F31706B3567643422207461726765745265663D2241637469766974795F3033616375746622202F3E0A20203C2F70726F636573733E0A20203C62706D6E64693A42504D4E4469616772616D2069643D2242504D4E4469616772616D5F666C6F77223E0A202020203C62706D6E64693A42504D4E506C616E652069643D2242504D4E506C616E655F666C6F77222062706D6E456C656D656E743D22666C6F775F3937316762753273223E0A2020202020203C62706D6E64693A42504D4E53686170652069643D224576656E745F30716675336F615F6469222062706D6E456C656D656E743D224576656E745F30716675336F61223E0A20202020202020203C6F6D6764633A426F756E647320783D222D3232382220793D223132222077696474683D22333622206865696768743D22333622202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D222D3232312220793D223535222077696474683D22323322206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F31316A32317A795F6469222062706D6E456C656D656E743D2241637469766974795F31316A32317A79223E0A20202020202020203C6F6D6764633A426F756E647320783D222D3132302220793D222D3130222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D22476174657761795F3139716E74746B5F6469222062706D6E456C656D656E743D22476174657761795F3139716E74746B222069734D61726B657256697369626C653D2274727565223E0A20202020202020203C6F6D6764633A426F756E647320783D2238352220793D2235222077696474683D22353022206865696768743D22353022202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F31706B356764345F6469222062706D6E456C656D656E743D2241637469766974795F31706B35676434223E0A20202020202020203C6F6D6764633A426F756E647320783D223138302220793D222D313230222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F3062653969706C5F6469222062706D6E456C656D656E743D2241637469766974795F3062653969706C223E0A20202020202020203C6F6D6764633A426F756E647320783D223139302220793D22313330222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F303361637574665F6469222062706D6E456C656D656E743D2241637469766974795F30336163757466223E0A20202020202020203C6F6D6764633A426F756E647320783D223339302220793D222D3130222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D224576656E745F30746E707A6F795F6469222062706D6E456C656D656E743D224576656E745F30746E707A6F79223E0A20202020202020203C6F6D6764633A426F756E647320783D223538322220793D223132222077696474683D22333622206865696768743D22333622202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D223538392220793D223535222077696474683D22323322206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F306F71627836315F6469222062706D6E456C656D656E743D22466C6F775F306F7162783631223E0A20202020202020203C64693A776179706F696E7420783D222D3139322220793D22333022202F3E0A20202020202020203C64693A776179706F696E7420783D222D3132302220793D22333022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F316D786C6537355F6469222062706D6E456C656D656E743D22466C6F775F316D786C653735223E0A20202020202020203C64693A776179706F696E7420783D222D32302220793D22333022202F3E0A20202020202020203C64693A776179706F696E7420783D2238352220793D22333022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F317268396C7A355F6469222062706D6E456C656D656E743D22466C6F775F317268396C7A35223E0A20202020202020203C64693A776179706F696E7420783D223131302220793D223522202F3E0A20202020202020203C64693A776179706F696E7420783D223131302220793D222D383022202F3E0A20202020202020203C64693A776179706F696E7420783D223138302220793D222D383022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F307637313572305F6469222062706D6E456C656D656E743D22466C6F775F30763731357230223E0A20202020202020203C64693A776179706F696E7420783D223131302220793D22353522202F3E0A20202020202020203C64693A776179706F696E7420783D223131302220793D2231373022202F3E0A20202020202020203C64693A776179706F696E7420783D223139302220793D2231373022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F31377532356F795F6469222062706D6E456C656D656E743D22466C6F775F31377532356F79223E0A20202020202020203C64693A776179706F696E7420783D223239302220793D2231373022202F3E0A20202020202020203C64693A776179706F696E7420783D223334302220793D2231373022202F3E0A20202020202020203C64693A776179706F696E7420783D223334302220793D22333022202F3E0A20202020202020203C64693A776179706F696E7420783D223339302220793D22333022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F31706A3265736D5F6469222062706D6E456C656D656E743D22466C6F775F31706A3265736D223E0A20202020202020203C64693A776179706F696E7420783D223439302220793D22333022202F3E0A20202020202020203C64693A776179706F696E7420783D223538322220793D22333022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F3166636A776C6A5F6469222062706D6E456C656D656E743D22466C6F775F3166636A776C6A223E0A20202020202020203C64693A776179706F696E7420783D223238302220793D222D383022202F3E0A20202020202020203C64693A776179706F696E7420783D223333352220793D222D383022202F3E0A20202020202020203C64693A776179706F696E7420783D223333352220793D22313022202F3E0A20202020202020203C64693A776179706F696E7420783D223339302220793D22313022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A202020203C2F62706D6E64693A42504D4E506C616E653E0A20203C2F62706D6E64693A42504D4E4469616772616D3E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('5003', 1, 'flow_mmjzmuzc.flow_971gbu2s.png', '5001', 0x89504E470D0A1A0A0000000D494844520000035800000154080600000039C29DFA000023494944415478DAEDDD7D6C5CE5BD2770EF8A2E177111208158C445F48F0AB155D55EA156800A52845A0102A950428D4D086928855244697B2182425BD257284DAF30156A9B056E6E161A6521D0284A8BED24769426256C95068770EB9B04488C8943368410F24ACF9EDFA98F77FC32F68C3DB167ECCF477A94C9CCD81E27F37B9EE73BCF73CEA9AB038063204992E3B66EDDBA78DDBA751FB6B6B626CDCDCDDA38B7969696A4BDBDFD9DB4CDF08E0400801A16E16AF5EAD5494F4F4F72E8D0216D82DAAE5DBB92B6B6B6BD69D89AEE5D090000352A56AE84ABAA0959879A9B9B377B570200408D8A6D81C24DF5B434601DF1AE0400801A15C70009365515B012EF4A000098E401EBFD77BB93ADEB9F4C36B5CCCD5ADC8EFB8422010B0000282360EDDBD39574FCE181E42FCBEEEED7E2BE784C3012B00000801203D6F64DBF1B14AEF2B663D352C148C00200004A0D589B573E543460C5638291800500009418B03A9ABF5F3460C56382918005000008580216000030BE012BCE1A582C60C5638291800500009418B03AD73C563460C5638291800500009418B076776D4C3A5EFCDEE0ED81E97DF19860246001000075A55F6878DBCB0B0605ACB84F2812B00000807202D6C18349E71F1F1FBC3D30BD2F1E138C042C0000A08480B56F4F57F2D7354D458FC18AC7E239C291800500000256B18075F060D2DDB92279E5F7F7150D57798BE7C473AD6609580000206095B96A65354BC00200004A0C58A5AC5A0DB79A2528095800002060F5B6D186ABBC094A0216000008589A800500000858021600002060690216000008589A800500000858021600002060095800008080A5095800002060690216000020600958000080802560010000029626600100808025D80858000080802560010000029626600100408D686868684EDBC50296800500008CD1F5D75F9F448BA0555F5F7FA1802560010000630C58056DF9502B5A029680050000941FB0FA56B40A8396802560010000A30C58852B5AB17550C012B00000E058048E29D904ACEA6A93FDFDA62702009844014BA0CCDAFAFAFAFAABA64D9B765C3C6FA20256FAA393871F7EB8DFCA4D636363F2C20B2F24279D7452D2D1D1D1F7D85B6FBD953D3FEEEBECEC4CAEBCF2CAACC573CF3EFBECE4D7BFFEF5903F239E1F5FB766CD9A615FCBFCF9F39365CB960D7A7D4B962CB182A506010030B91B3260F50B56B9F10E586D6D6D5930FAC10F7E908598458B1625E96BCA5A04A93CDC2C5CB830BBFDDA6BAF252B57AE4C2EB8E082E4DA6BAF4DF6EFDF9F1C3870A0EFFB9D78E289C965975D366C788AEFB763C78E61C3DEB9E79E9BBDAEB3CE3A2B79E9A597B2FBE2E7C57D713B7EAE80A506010010B0D63634345C3D30584D54C0DAB76F5FBF15A5E5CB97F7859C589D8AC7F2FB0A57AF5E7CF1C521BFDFC080F5F2CB2F67C1280F47B10A75D1451725B7DD765B5F588ADBF9F3172C5890AD743DF1C413D9CF8F3017A12F7F4DF1B8152C350800808035E48AD54407AC3CB8CC9C3933D9B66D5B76FB8D37DEE80B58F1E7F6EDDBFB9EFBF6DB6F67F7157B9D030356E1EA56B48F7DEC63C9673EF399A2AFE5D9679FCD82D725975C9285AC7BEFBD3739FDF4D3B3FBCE3BEFBCE4E9A79F1E71054CC0528300000216E31EB062352A82CB273EF189A4A9A9290B471170CE39E79C2CCCC4E3ADADAD59E0CABF66F7EEDD65AD600D6CC305AC3CBCC50AD6534F3D95BDB6087ED1E276BCAE575F7DB52FFC09586A10000093BBAA095879608A3015A12842CC473EF29141DB00E376BE4D7034012B7EA7AF7CE52BD9F738E38C33B2163F2B4E865137E078AABD7BF7F6FDCC086279B88AE017F76DD9B2C5164135080080C95D7506AC083403C3D4C68D1BFB9DD8A2F0F66802D69E3D7BFA42D4485B040BB72D2E5EBCB8DF56C338D985B308AA4100004CEEAA3660C5492E22CC7CF6B39FED3BE9447E2C569CA062CE9C39D9EDD89A77ACB7080E0C58F90A56BE8A15AB6B1B366C10B0D42000002677D519B0627529C24C1C6B5578F6C0BADE55AB0854038FDB2A7C7EDEE238ADDE3092DC7EFBEDD97D71728C085BD1F29074DA69A725679E7966763B5A9CC822BE264E173F52C0AA2BE11A5A02961A040010B098B08035DC0AD2C08BFDE6D7C1AA2B722C54AC78C563119A8A9D45B09C9FBF74E9D241F709586A10000093BB9A0B589A80050080C99D80A509586A100040C042C012B0D42000002677029680A506010030B913B034010B0000933B014B13B0D42000002677029680A506010030B913B0042C35080080C99D80A509586A100040C012B034014B0D02006072276009586A100000933B014B13B0000030B913B034014B0D02000858085802961A0400C0E44EC012B0D4200000267702962660A9410000933B014B13B0D42000002677029680A506010030B913B0042C35080080C99D80A509586A100040C012B0041B014B0D02006072276009586A100000933B014B13B0000030B913B034014B0D020008582677029680A506010030B913B0042C35080080C95DF56B6D6D156CAAA71D4803D61135080080C95D8D6A6F6FEFEEE9E9116EAAA0757575FD360D589BD52000002677356AC58A155F58B56AD5BB3B77EEFC40C899B895AB08572D2D2D6FA46DBA1A0400C0E4AE86A593FAAB9A9B9BD7C7F6B43806481BF716FFEE9B2773B8528300002677801A0400C0E40ED42000002677A006010030B903D4200080C91DA006010030B90335080080C91DA84100004CEE0035080080C91DA84100004CEE400D0200607207A8410000933B400D02006072076A100000933B5083000098DC016A1000C0E40E5083000098DC811A0400C0E40ED42000002677801A0400C0E40ED42000002677A006010030B903D4200080C91DA006010030B90335080080C91DA84100004CEE00350800607207A84100004CEE400D02006072076A500D02305A49921CB775EBD6C5EBD6ADFBB0B5B535696E6ED6C6B9B5B4B424EDEDEDEFA46D8677242677A0068DFBC67DA0864527BB7AF5EAA4A7A7273974E89036416DD7AE5D495B5BDBDEB4D39DEE5D8980056AD0B86FDC076A547C82A593AD9ACEF6507373F366EF4A042C5083C67DE33E50A3627B804EAE7A5ADAD11EF1AE44C0023568DC37EE03352AF602EBE0AAAAA335B146C0023568DC37EE0393BDA37DFFDDEE64EBFA27934D2D73B316B7E33E9DA38E16933B5083C67DCDB80F94D1D1EEDBD39574FCE181E42FCBEEEED7E2BE784C07A9A3C5E40ED4A0715F33EE032576B4DB37FD6E50279BB71D9B96EA2075B498DC811A34EE6BC67DA0D48E76F3CA878A76B4F1980E52478BC91DA841E3BE66DC074AEC683B9ABF5FB4A38DC774903A5A4CEE400D1AF735E33EA0A3D5D16272070858C67DE33E30BE1D6D9C3DA858471B8FE92075B498DC811A34EE6BC67DA0C48EB673CD63453BDA784C07A9A3C5E40ED4A0715F33EE032576B4BBBB36261D2F7E6FF03681F4BE784C07A9A3C5E40ED4A0715F33EE0375A55F7070DBCB0B0675B4719FCE51478BC91DA841E3BE66DC07CAE9680F1E4C3AFFF8F8E06D02E97DF1980E52474B457DAE777277B97F0A10B08CFBC67D609275B471C5F6BFAE692ABA173B1E7355771D2D15F3E9B4ED495B53EF9F57F9270101CBB86FDC072643477BF060D2DDB92279E5F7F715ED64F316CF89E7FA544B47CB987C2E6DBBD236ABE0EF11B2AC64818065DC37EE03B5DCD18EF4E9954FB574B454DCE57543AF58E5A1CB4A160858C67DE33E50AB1D6D299F5E0DF7A9960E53474B59F26D81979719BE0001CBB86FDC076AA1A31D6D279B371DA68E96924DABFBFB0AD58C119E2764C17815E5B469C745C04ADB2B69FB5F0D0D0DF7A4EDF21933669C69DC37EE1BF7815175B49A8E9671911F63757589CFCF439663B2E018BBEEBAEBFE5B6363E33FD7D7D7CF4CC3D5CFD3A0D592B69EDED612F7A5EDA678CE15575C71BC715F33EE4F4EB366CD3A25ADF9E9696B4ADBDAB475F77E0093B7F8FBDAB4AFF84DDA27CC48DB6955F1C277ECD8F1A9254B96FCEB2F7FF9CB8EFBEFBF7FDF1D77DCF1E10D37DCD0F7C26FB9E596C3DFFEF6B7773FF8E083ED8F3CF2C86DE92FFA0FFEBB75B43A5A6ADC8575A33BB62A42D93E210B2646AC62A5A1EAB2DE55AD85BDAB5C1FD4D26A9771DFB8CFC8D2C074555AD34BD37A3E3A20508DD8D2AF694EDBD5B11A3EAE2F3A4992E3D6AE5D7BCFA38F3EDA9D06A8E4273FF949F2DC73CF251B366C48BABABA92A3478F26B9DDBB77271B376E4C9E7FFEF9E4B1C71E4BD28075F4EEBBEFFEE3ECD9B33FE5BF5F47ABA3A5064DAB2B6D5B6031B60B4215A996D5AEF475FC63FA73EE32EE1BF719BDB4663F9DD6D1BA72435591B63E3E70199717DED6D636FB17BFF8C5BEDB6FBF3D59BC7871D2DDDD9D9463CF9E3DD99BF1EB5FFFFA913BEFBC734DFAE23FEAED2060E968A9117938BA7A8CDFE773421654B7F15EED4ABFD7C5BD9F9E3F33DC6E1FE3BE719F213EF99C36EDB8B4767E32D48AD59C3973B2CCB266CD9AE4CD37DF4C0E1C38906592C3870F677F5FB76E5DB650F4C0030F140B5A4DC76C075EAC5A2D5AB4E895D9B36727CF3CF34CDF8B1BAD58E58A55AD1B6FBCF1C8CD37DF3CC75B43C0D2D152E52EAEABEC31544EE10E35E658AE76C5F11F0513BACDF149BC71DFB8CFC86EB8E1867F1AB86A95E68BE4C9279F2C7B21E8F5D75F4FE6CF9F1F3BEE0686AC57E2E754F485A72FEEA34D4D4D3D77DD7557F6832B29BEDF37BFF9CD03B7DC72CB42C76709583A5AAA385C45189A5EE1EFEBC41730095462B52B7DDE0F064CE80EA4ED36E3BE719F613F98382FADBDB70A6B270E5DEAE9E919533E89439CE6CE9D3B30646DAFD8CEBB0857B1253096CD627BDFB110AB613FFAD18FF6DF7CF3CDCBC7FD8032014BD3D132BC7C3BDFF463F8FD9DF80226997257BBE280FC2207DCC796C1538CFBC67DFA8B15A5C27015AB56AB56ADEA772E88B15ABD7A75F67D2B1AB2625B60AC5C45B81AEB96C052B60CFEF0873F7C2FFD25E67BCB08583A5AAA44BE2D30B6F1FD97B4DDD4FBE7580CF57D6C1784296298D5AEE1CE76F64A0431E3BE719FBFEB3DE6AA6F5B609CC1FCB5D75E3B2619258ED11AB065F0953829CDA85F7C1C7315DB02DF7BEFBD643C4488BBF3CE3BDF4BFF91EEF1D611B074B45441B8CAB7054618FA9FF1B953EF9FA30D59C37D1F67178429AABEBEFE7F947046B3A3E984F2BBC67DE33ED9D6C09F14AE5C1DAB705518B20A2F431527BE18D50B6F6F6FBF254E6851E963AE4A39262BFD050EA4C9F063DE3E02968E960992879D7C5BE04DBDA1281943C82A0C57799B39E039F97644DB05610A49276BD3860B5669DB92B6FF93B64EE3BE715FBD64A762EF5BF18D6D81E321B60B0ED8BE5BDE581D5B037FFEF39FBF1F670B9C08CF3DF7DCBB69C87ACE5B48C0D2D13201A60D1172860A47E584ACA1BE7E7E91AFB75D10A6DE84F1B601A1AA3B8EBD8A8B9D0EDC8A64DC37EE4F75855B03E38416953CE66A24034E7CB1BEAC7347C44584E33A57C7FAB8ABE18EC79A3D7BF6CE7CBF3102968E967172615DF1EB5C8D36649513AE72B60BC2D40A584D695B9BB6FBE3D379D7C132EE33B4FAFAFAAB0AB7068EF56C81A339BB60E1F158F12148C92F7EDEBC79DD7141AE89B474E9D2384BC7BF7B2B09583A5AC649BE3D6F56996169B890359A7035F0F5085930C995F329B871DFB83FC53F8CE83BDB665CE76A222C5CB8B030603597F4C277ECD8F1A95B6EB9A5EC0B73555A9C12BEB1B1F1FFBA36968E5647CB78CC6FCA0833A586ACB184AB5CAC64EDAA734C1660DC37EE4F7171B982C263AF262AABC4AA59E1092FD2D774DA882F7EC99225FFFAF0C30F27D5E0DE7BEF5D1F4B8153F14D1489386D17EB6875B454B66686F0E9BAE2DB02471BB22A11AE0A4396EB64813ECCB86FDC9FD2EFFF34CC4CCF43CD9C39732634A3C425AC0A02D68C117FC1471F7D74D373CF3D571501EBA9A79E7A65D4A741AC71854B8F69C8BC5047ABA3A5323533447819695B60B921EBBF56305CE56C17047D9871DFB83FA5DFFFBDC72A66CF9BE84399222BE5AF257DBDBF19F117BCFFFEFBF76DD8B0A12A02D69FFFFCE7CE38E8732ABFD10ADAF2A192BD8E56474B793533446819CBCAD05021EB3F2A1CAE0AC3A0B30B8271DF786BDC9F92EFFFDE13C1648FAF59B36642334A5C17ABE0B58E9C55EEB8E38E0F27FAF8ABDC3BEFBCF37E9CAAD41BADDF39F7FB2DA1EA6875B4945733BD3E5DC1B03254C8AA74B82A0C5956B2C0B8AF19F7A7DCFB3F32417EFF9B6FBE39A119A5ABABABDF651546FC05E3A0ADF13C9FFC48E2857BA30DD996C712AA8E56474B793553F7FFAF3335AB823F3EB6050E5CB9FA8FDEFB2BCDC588C1B8AF19F7A7DCFBBFF0EF870F1F9ED07C123FBFF0F594F40B569312FEC1A774D3D15657F39EACEEF6C52F7E310F3F8F57705C186E05AB9C8B1197E367BDDFFF14C332546C0267DCD78CFB35D2AA2DA3D4DA0AD63E2B58835A7666C5FC9A19D5DAD12E59B22439FBECB38B3EFEEAABAF26AFBDF6DAA0FB63D2F8D4534F8DF8FDE3798D8D8D3EC9A2EC9AA9ABEC36BB528EC1AA74C8B28205A3EC238CFBE3DFCA1DAF5F78E185E4DC73CFB582650C1FF4FE2FBCFFC08103B5B582F5B5AF7DED50B51C83B573E7CE0EC760159D24D6555B477BE2892726975D7659D639C6E92B4F3DF5D4E43BDFF94EF6F7E860D7AE5D3BA8D37DE9A59792D6D6D6ACF3CD9FF7C4134F24CF3EFB6C767BC78E1D453BEC4B2FBD54474BD9353320A48C2564153B15FB506711AC54C88A7DE8FBEA1C830553216055FDB85F6AC02A365EC724F9820B2EC8DACC9933B379C099679E99B5B81D2DE604C3CD078CFB53670C2F3C06EBF5D75FAFAD63B0EEB9E79EB7ABE52C82E9847C95B3085EBFB6A1A1E1EA625779AFA68E363AC0A79F7EBAEF13A873CE39A7DF638B162DEAF7FC38034CFCB96BD7AE24FDFDFA05ACF83382D7703FEBF4D34FD7D15276CD1418CBF5A546BACE55A917232EC7B4B46D4FDB0CFFDB30A90356CD8CFBA5CE0D861BAFF7EFDF9F747676F67D405B18B0E254DCE79D779E152C6378FE9CDA3D8BE0DCB9735FAC96EB60CD9B376FE914BE0ED6709FBE576DC03AFFFCF38BAE60AD5CB9B26F7B607EDFF6EDDBB3DBD75E7B6DDF7D85B7F3AF19F889573C76FCF1C7EB6829BB660618CD76BB522F225CC990E5EC8130F90356CD8DFB23B552C7EB0852279D74D2A08075DA69A725D75C738D80650CCF9FD3771DACF8D0BEA6AE83F5D0430F7DF991471EF95B3504AC5B6FBD7569FC637BDBD54EC0CA57A9865BC18A4FABF2FB366EDC98FDFDACB3CE4A3EFFF9CFF76D0938E18413B2F035D4CF89AD86F1B511E0A2F3D6D13246E584AC52C3552543967005532060D5E2B83F522B75BC8E63B6A30D0C589FFCE427052C0A6B787A1E6AE6CC9933A1192516120A4E253FF2CE9259B366FDC3ECD9B30FEFDEBD7BA2AF8115C75FED8AD7E32D35B90256E17DF1A9557EBB700F76FC7DF5EAD5C3EEE78ED5ADB8ADA3A58221EBAA0A86AB4A84AC785DA3DDC60808585571FCD548E375FEC16BB40855D1F2B9447C5DB57D986ADC9F1869263825ADE32379B0D9B265CB8464949E9E9E3877C0DF0A02D66925FD02692A5CB974E9D2090D584D4D4DFF96BEE87FF776AAAD8055CA16C1C2E7C70AD6B66DDBB2DB6D6D6D4386AFA1B61BC4715AF9F37EFAD39FEA68A9840831BB8A8499D186ABB184AC3C5C59B90201ABE6025629E3758CFF575C7145D6863AC945CC25EEBAEBAEEC6B3B3A3A042CA28E97E6C1E657BFFAD5846494850B17F6BB1072C92F7EF6ECD99FFAEA57BF7A74A24E8178F4E8D1EDE90BFECF341DFEB3B7526D05ACFCC4140357B0E6CF9F3FE4F34F3EF9E4E4EDB7DFCE6EC7892E465AC18AFBE339F9DFE3842C71DF82050B74B4542A640DB59275D318C2D570216B6691E74EAB732A7610B06A386095325EC73C33DAB265CB860C588EC162A03874280F3737DE7863B69A349E6287DF4D37DD54B87A757559BFC037BEF18DB6893AD9C58F7FFCE3A7D217BDD8DBA8763BDA8101AB58E71B6FCEFC769C9A7DB815ACB86FA88E363E49C8035AE136031D2DA334D476C1C270349A7055CEF7B9B0EEEF2B69D3FD578080558B01ABDCF13A0F5A713B0E27C8C7FF58B58A136309580CA8E5BEB309CE9D3B775CAFDF1B3FAFF054F2659E58ABAEEEBAEBAEFBEF5FFEF2970F8DF779E6D3426A4B5FF0BEF4E77FCC5BA8763BDAD82A78C925970CFB9C383D7B61671C171E8EEB5CC4A75BF1F758D98AC7E26417679C714676F1E262DF6BF9F2E5D9D74CF4BF878E765285AC81C73E45189A5937F6EB590DF77DF26D8AB60582805573016B2CE3F5DEBD7BFBC6FF871F7ED8858629EA4B5FFAD2E70AAF99B56AD5AA71C928B1B3AAF0E73634348C6E97496363E39D77DD75D707E3B55570FFFEFD9BD29FB9297DD1FFE2ED33793EC99A4A4D473BE942D6789EBDCFD90241C032EE1BF729AD9E7F96079D1B6EB8210B3FC7FABA573366CCF85B41C01ADB65A46EBEF9E6050F3EF8E0310F59478F1E7D7DF6ECD92BD217FCB8B78D8E56474B9518AF1525670B0401CBB86FDCA744B135AF70AB6084AC6375F1E1085737DD74D38705E1EA95EBAEBBEE1FC7FC0BA4C1E785EF7EF7BBEF1DAB90152B5769905B19C75D392DBB8E56474B1586AC63197EF2EF6FE50A042CE3BE719F12A5A1EA9FD2BAEE2C0C59B15DB092C764C5CAD88095ABED69FB68C552626363E3AFEEBCF3CEF72A7D4C561C73D5BB2DF071E14A47ABA3A54A1DABED82F9B6402B57206019F78DFB945FD71F2D0C59F9892FC67A76C1385BE080135A54365C15AAAFAFBF234D87EF2F5AB468CFE1C387C77C2AF6DEB305EE73CC958E5647CB140C5971B6C0EE3A2B57206019F78DFB8C5AEF4AD6DAC23014A7707FF2C92793EEEEEEB22F221C67BB2C3C157BBE2DF09884AB5C9C5DB0A1A1E17FA73FF8DDC58B176F4913DE91725EF83BEFBCD31117114EBFC76BB12530FDF33C6F0D1DAD8E961A51A9ED82D3842B10B08CFBC67D2A2376DBD5D7D7FF624028CADA7DF7DD979DFE3F8ED18A9D78F92251FCD9D5D5951D63F5FCF3CF6717B66E6C6CFCDB10DFA369CCC75C952AFD253E91B6DFA42FE4BD6F7DEB5B1BE6CF9FBFE14F7FFAD396B7DE7A6B7F419EDA17816AEDDAB5ABE6CD9BB7F4D65B6F8DAB2FEF4A43D5332E22ACA3D5D152A3C6BA92957FBDEB5C818065DC37EE5341BDA7705F3B54D01A455B3FEA53B18F551C37D5FBCBC4E912E34415DBD276A4E0C575F7FEA24D71F565C759E96875B44CA29075F928BECED90241C032EE1BF739862273A435BF74402629A9A5A1AA396D57977D1161042C4D474B4542563961C9D90241C032EE1BF71947B366CD3A250D5BD7C7424FEF824FF78040952D04C5AEBC3454CD8843A1FCABA1A3D5D132B14ABD4E96B305828065DC37EE033A5A4D474B89216BB8F034ADEED89CE21D10B034E33EA0A3D5D1322915DB2E78719DB305828065DC37EE033A5A4D47CBA84256E14A551EBA66F8A70101CBB86FDC0774B49A8E96D187AC9FD5D91608029671DFB80FE868351D2D637679EF44CE092D40C032EE1BF7011DADA6A3C5440ED4A5715F33EE8380A5E968319103042CCDB80FE86875B498C801EAD2B86FDC0774B49A8E16010BD4A571DFB80F08589A8E1613395097C67DCDB80FE86875B498C801029666DC0774B43A5A4CE4007569DC37EE033A5A4D478B8005EAD2B8AF19F741C0D274B498C801029666DC0774B43A5A4CE4007569DC37EE033A5A1DAD77250216A84BE3BE711FA851ADADAD3AB8EA6907D28EF68877250216A84BE3BE711FA851EDEDEDDD3D3D3D3AB92A685D5D5DBF4D3BDACDDE950858A02E8DFBC67DA046AD58B1E20BAB56AD7A77E7CE9D1FE8EC26EE13ACE8645B5A5ADE48DB74EF4A042C5097C67DE33E50C3D2E2BEAAB9B9797D2C53C75E606DDC5BFCBB6FD6C9226081BA34EE1BF7010013395097000098C801EA1200C0440E5097000098C881BA0400C0440ED4250000267280BA0400309103D42500002672A02E0100309103D4250080891CA02E010030910375090080891CA84B00004CE400750900602207A84B00004CE4405D0200602207A84B00001339405D020098C8F9570075090080891CA84B00004CE400750900602207A84B00004CE4405D0200602207EA1200001339405D020098C801EA12000013395097000098C801EA1200C0440E5097000098C881BA0400C0440ED4250000267280BA0400309103D42500002672A02E010030910375090080891CA02E01004CE40075090080891CA84B00004CE400750900602207A84B00004CE4405D0200602207EA1200001339405D020098C801EA12000013395097000098C881BA0400C0440E50970000267280BA0400C0440ED4250000267280BA0400309103D42500002672A02E010030910375090080891CA02E01004CE40075090080891CA84B00004CE400750900602207A84B0000133913395097000098C881BA0400C0446EF24892E4B8AD5BB72E5EB76EDD87ADADAD497373B336CEADA5A525696F6F7F276D33D42500002672352CC2D5EAD5AB939E9E9EE4D0A143DA04B55DBB76256D6D6D7BD3B0355D5D0200602257A362E54AB8AA9A9075A8B9B979B3BA0400C044AE46C5B640E1A67A5A1AB08EA84B00004CE46A541C0324D85455C04AD42500002672933C60BDFF6E77B275FD93C9A696B9598BDB719F502460A94B0000018B3202D6BE3D5D49C71F1E48FEB2ECEE7E2DEE8BC70423014B5D020008589418B0B66FFADDA07095B71D9B960A460296BA040010B02835606D5EF950D180158F09460296BA040010B028316075347FBF68C08AC70423014B5D0200085808580296BA0400C0446E7C03569C35B058C08AC70423014B5D020008589418B03AD73C563460C563829180A52E0100042C4A0C58BBBB36261D2F7E6FF0F6C0F4BE784C3012B0D425008080455DE9171ADEF6F28241012BEE138A042C7509002060514EC03A7830E9FCE3E383B707A6F7C563829180A52E0100042C4A0858FBF674257F5DD354F418AC782C9E231C0958EA1200C0444EC02A16B00E1E4CBA3B5724AFFCFEBEA2E12A6FF19C78AED52C014B5D020098C8095865AE5A59CD12B0D425008080458901AB9455ABE156B30425014B5D020098C80958BD6DB4E12A6F829280A52E01004CE4042C4DC05297000002967F05014BC05297000098C809589A80050080899C80A50958EA120040C042C012B0D42500002672029680A52E0100309113B034010B00001339014B13B0D42500808085802560A94B00004CE4042C014B5D020060222760690296BA0400309113B0041B014B5D0200602227600958EA1200001339014B13B000003091AB110D0D0DCD69BB58C012B0D4250000267215F877891641ABBEBEFE42014BC05297000098C88D316015B4E543AD6809580296BA0400C044AEFC80D5B7A25518B4042C014B5D0200602237CA8055B8A2155B07052C014B5D0200504E90D08669025675B5C9F4DED23B0100301582E7FAFAFAFAABA64D9B765C3CAFDA03D68B2FBE1813F564FFFEFDC9B265CB92993367262FBCF04272E5955726B366CDB2820500004C48C0EA17AC72D51EB0225CCD9B372F0B58070E1CE877FFBDF7DEDBF7F7B7DF7E3BB9F4D24BB3F0B570E1C2E4A28B2ECA7EEFF87B1ECA162C58909C70C2090216000030EA80B5B6A1A1E1EA81C1AA1602D692254BFAB63046A09A33674EDFED6BAEB966D0F32384C563B1D2953FEF89279EC8FE8C9015C1EBECB3CF16B0000080B203D6902B56B512B0366EDC9805A3679F7DB6DF6A55DC5EBE7C79B268D1A2ECF6CA952B07AD78C56A557EBBA3A323FBF3E9A79F4EDE7AEBADECF6F6EDDB052C0000A0F2AA3560EDD9B3270B596BD7AE4DCE3FFFFC2C289D7CF2C9D9DFF3E7BCF1C61B59608A95AEBD7BF766C12AFE3E7FFEFCA4A9A929BBBD78F1622B580000C0D40E58D1225445688AF0F4F2CB2F276BD6ACC9FE9EB7E38F3F3E0B53F9F3F7EDDB9785A9383146BE8295AF5AC50A563CDED9D92960010000532F6045308AB67AF5EAEC0417718C557E7F6C112CF635F916C1085AF9AA56AC5E5D76D965D94A96800500004CB98055783C569C21B03044150B58A79E7A6AB6A5B0ADAD2D5BF9CA9F1F2B584ED30E00004CC980951F5FF5F18F7F3CD9B66D5BBF6B60C5FDD75E7B6DDFED08535BB66CC96E9F7BEEB9D9B6C00864F969DBEB7A8FC1CA6FC78933042C000060CA04AC81ADF01A58C55A1C6355CEF3052C0000604A06ACA9D2042C000010B034010B000010B0042C000040C012B0000000014B13B0000040C0D2042C000040C012B0000000014BC0020000042C4DC0020000014B13B0000000014BC0020000042C4DC0020000014B13B0000000014BC0020000042C010B000010B034010B0000042C4DC0020000042C010B000010B0042C000040C0D2042C000010B034010B000010B0042C000040C0D2042C000010B034010B000010B0042C000040C012B00000806AD6DADA2AD8544F3B9006AC23DE95000050A3DADBDBBB7B7A7A849B2A685D5D5DBF4D03D666EF4A0000A8512B56ACF8C2AA55ABDEDDB973E70742CEC4AD5C45B86A696979236DD3BD2B0100A086A593FAAB9A9B9BD7C7F6B43806481BF716FFEE9B852B000000000000000000000000000000000000000000000000000000000000A0A6FD3F848485A164B590560000000049454E44AE426082, 1);
INSERT INTO `act_ge_bytearray` VALUES ('5006', 1, 'flow_mmjzmuzc.bpmn', '5005', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C2220786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E63652220786D6C6E733A62706D6E64693D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F44492220786D6C6E733A6F6D6764633D22687474703A2F2F7777772E6F6D672E6F72672F737065632F44442F32303130303532342F44432220786D6C6E733A64693D22687474703A2F2F7777772E6F6D672E6F72672F737065632F44442F32303130303532342F44492220786D6C6E733A7873643D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D6122207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D22666C6F775F393731676275327322206E616D653D22666C6F775F6D6D6A7A6D757A63223E0A202020203C73746172744576656E742069643D224576656E745F30716675336F6122206E616D653D22E5BC80E5A78B223E0A2020202020203C6F7574676F696E673E466C6F775F306F71627836313C2F6F7574676F696E673E0A202020203C2F73746172744576656E743E0A202020203C757365725461736B2069643D2241637469766974795F31316A32317A7922206E616D653D22E794B3E8AFB7E4BABA223E0A2020202020203C696E636F6D696E673E466C6F775F306F71627836313C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F316D786C6537353C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F306F71627836312220736F757263655265663D224576656E745F30716675336F6122207461726765745265663D2241637469766974795F31316A32317A7922202F3E0A202020203C6578636C7573697665476174657761792069643D22476174657761795F3139716E74746B223E0A2020202020203C696E636F6D696E673E466C6F775F316D786C6537353C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F317268396C7A353C2F6F7574676F696E673E0A2020202020203C6F7574676F696E673E466C6F775F307637313572303C2F6F7574676F696E673E0A202020203C2F6578636C7573697665476174657761793E0A202020203C73657175656E6365466C6F772069643D22466C6F775F316D786C6537352220736F757263655265663D2241637469766974795F31316A32317A7922207461726765745265663D22476174657761795F3139716E74746B22202F3E0A202020203C757365725461736B2069643D2241637469766974795F31706B3567643422206E616D653D22E983A8E997A8E4B8BBE7AEA1223E0A2020202020203C696E636F6D696E673E466C6F775F317268396C7A353C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F3166636A776C6A3C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F317268396C7A352220736F757263655265663D22476174657761795F3139716E74746B22207461726765745265663D2241637469766974795F31706B3567643422202F3E0A202020203C757365725461736B2069643D2241637469766974795F3062653969706C22206E616D653D22E7BB8FE79086223E0A2020202020203C696E636F6D696E673E466C6F775F307637313572303C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F31377532356F793C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F307637313572302220736F757263655265663D22476174657761795F3139716E74746B22207461726765745265663D2241637469766974795F3062653969706C22202F3E0A202020203C757365725461736B2069643D2241637469766974795F3033616375746622206E616D653D22E4BABAE4BA8B223E0A2020202020203C696E636F6D696E673E466C6F775F31377532356F793C2F696E636F6D696E673E0A2020202020203C696E636F6D696E673E466C6F775F3166636A776C6A3C2F696E636F6D696E673E0A2020202020203C6F7574676F696E673E466C6F775F31706A3265736D3C2F6F7574676F696E673E0A202020203C2F757365725461736B3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F31377532356F792220736F757263655265663D2241637469766974795F3062653969706C22207461726765745265663D2241637469766974795F3033616375746622202F3E0A202020203C656E644576656E742069643D224576656E745F30746E707A6F7922206E616D653D22E7BB93E69D9F223E0A2020202020203C696E636F6D696E673E466C6F775F31706A3265736D3C2F696E636F6D696E673E0A202020203C2F656E644576656E743E0A202020203C73657175656E6365466C6F772069643D22466C6F775F31706A3265736D2220736F757263655265663D2241637469766974795F3033616375746622207461726765745265663D224576656E745F30746E707A6F7922202F3E0A202020203C73657175656E6365466C6F772069643D22466C6F775F3166636A776C6A2220736F757263655265663D2241637469766974795F31706B3567643422207461726765745265663D2241637469766974795F3033616375746622202F3E0A20203C2F70726F636573733E0A20203C62706D6E64693A42504D4E4469616772616D2069643D2242504D4E4469616772616D5F666C6F77223E0A202020203C62706D6E64693A42504D4E506C616E652069643D2242504D4E506C616E655F666C6F77222062706D6E456C656D656E743D22666C6F775F3937316762753273223E0A2020202020203C62706D6E64693A42504D4E53686170652069643D224576656E745F30716675336F615F6469222062706D6E456C656D656E743D224576656E745F30716675336F61223E0A20202020202020203C6F6D6764633A426F756E647320783D222D3232382220793D223132222077696474683D22333622206865696768743D22333622202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D222D3232312220793D223535222077696474683D22323322206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F31316A32317A795F6469222062706D6E456C656D656E743D2241637469766974795F31316A32317A79223E0A20202020202020203C6F6D6764633A426F756E647320783D222D3132302220793D222D3130222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D22476174657761795F3139716E74746B5F6469222062706D6E456C656D656E743D22476174657761795F3139716E74746B222069734D61726B657256697369626C653D2274727565223E0A20202020202020203C6F6D6764633A426F756E647320783D2238352220793D2235222077696474683D22353022206865696768743D22353022202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F31706B356764345F6469222062706D6E456C656D656E743D2241637469766974795F31706B35676434223E0A20202020202020203C6F6D6764633A426F756E647320783D223138302220793D222D313230222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F3062653969706C5F6469222062706D6E456C656D656E743D2241637469766974795F3062653969706C223E0A20202020202020203C6F6D6764633A426F756E647320783D223139302220793D22313330222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D2241637469766974795F303361637574665F6469222062706D6E456C656D656E743D2241637469766974795F30336163757466223E0A20202020202020203C6F6D6764633A426F756E647320783D223339302220793D222D3130222077696474683D2231303022206865696768743D22383022202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C202F3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E53686170652069643D224576656E745F30746E707A6F795F6469222062706D6E456C656D656E743D224576656E745F30746E707A6F79223E0A20202020202020203C6F6D6764633A426F756E647320783D223538322220793D223132222077696474683D22333622206865696768743D22333622202F3E0A20202020202020203C62706D6E64693A42504D4E4C6162656C3E0A202020202020202020203C6F6D6764633A426F756E647320783D223538392220793D223535222077696474683D22323322206865696768743D22313422202F3E0A20202020202020203C2F62706D6E64693A42504D4E4C6162656C3E0A2020202020203C2F62706D6E64693A42504D4E53686170653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F306F71627836315F6469222062706D6E456C656D656E743D22466C6F775F306F7162783631223E0A20202020202020203C64693A776179706F696E7420783D222D3139322220793D22333022202F3E0A20202020202020203C64693A776179706F696E7420783D222D3132302220793D22333022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F316D786C6537355F6469222062706D6E456C656D656E743D22466C6F775F316D786C653735223E0A20202020202020203C64693A776179706F696E7420783D222D32302220793D22333022202F3E0A20202020202020203C64693A776179706F696E7420783D2238352220793D22333022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F317268396C7A355F6469222062706D6E456C656D656E743D22466C6F775F317268396C7A35223E0A20202020202020203C64693A776179706F696E7420783D223131302220793D223522202F3E0A20202020202020203C64693A776179706F696E7420783D223131302220793D222D383022202F3E0A20202020202020203C64693A776179706F696E7420783D223138302220793D222D383022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F307637313572305F6469222062706D6E456C656D656E743D22466C6F775F30763731357230223E0A20202020202020203C64693A776179706F696E7420783D223131302220793D22353522202F3E0A20202020202020203C64693A776179706F696E7420783D223131302220793D2231373022202F3E0A20202020202020203C64693A776179706F696E7420783D223139302220793D2231373022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F31377532356F795F6469222062706D6E456C656D656E743D22466C6F775F31377532356F79223E0A20202020202020203C64693A776179706F696E7420783D223239302220793D2231373022202F3E0A20202020202020203C64693A776179706F696E7420783D223334302220793D2231373022202F3E0A20202020202020203C64693A776179706F696E7420783D223334302220793D22333022202F3E0A20202020202020203C64693A776179706F696E7420783D223339302220793D22333022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F31706A3265736D5F6469222062706D6E456C656D656E743D22466C6F775F31706A3265736D223E0A20202020202020203C64693A776179706F696E7420783D223439302220793D22333022202F3E0A20202020202020203C64693A776179706F696E7420783D223538322220793D22333022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A2020202020203C62706D6E64693A42504D4E456467652069643D22466C6F775F3166636A776C6A5F6469222062706D6E456C656D656E743D22466C6F775F3166636A776C6A223E0A20202020202020203C64693A776179706F696E7420783D223238302220793D222D383022202F3E0A20202020202020203C64693A776179706F696E7420783D223333352220793D222D383022202F3E0A20202020202020203C64693A776179706F696E7420783D223333352220793D22313022202F3E0A20202020202020203C64693A776179706F696E7420783D223339302220793D22313022202F3E0A2020202020203C2F62706D6E64693A42504D4E456467653E0A202020203C2F62706D6E64693A42504D4E506C616E653E0A20203C2F62706D6E64693A42504D4E4469616772616D3E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('5007', 1, 'flow_mmjzmuzc.flow_971gbu2s.png', '5005', 0x89504E470D0A1A0A0000000D494844520000035800000154080600000039C29DFA000023494944415478DAEDDD7D6C5CE5BD2770EF8A2E177111208158C445F48F0AB155D55EA156800A52845A0102A950428D4D086928855244697B2182425BD257284DAF30156A9B056E6E161A6521D0284A8BED24769426256C95068770EB9B04488C8943368410F24ACF9EDFA98F77FC32F68C3DB167ECCF477A94C9CCD81E27F37B9EE73BCF73CEA9AB038063204992E3B66EDDBA78DDBA751FB6B6B626CDCDCDDA38B7969696A4BDBDFD9DB4CDF08E0400801A16E16AF5EAD5494F4F4F72E8D0216D82DAAE5DBB92B6B6B6BD69D89AEE5D090000352A56AE84ABAA0959879A9B9B377B570200408D8A6D81C24DF5B434601DF1AE0400801A15C70009365515B012EF4A000098E401EBFD77BB93ADEB9F4C36B5CCCD5ADC8EFB8422010B0000282360EDDBD39574FCE181E42FCBEEEED7E2BE784C3012B00000801203D6F64DBF1B14AEF2B663D352C148C00200004A0D589B573E543460C5638291800500009418B03A9ABF5F3460C56382918005000008580216000030BE012BCE1A582C60C5638291800500009418B03AD73C563460C5638291800500009418B076776D4C3A5EFCDEE0ED81E97DF19860246001000075A55F6878DBCB0B0605ACB84F2812B00000807202D6C18349E71F1F1FBC3D30BD2F1E138C042C0000A08480B56F4F57F2D7354D458FC18AC7E239C291800500000256B18075F060D2DDB92279E5F7F7150D57798BE7C473AD6609580000206095B96A65354BC00200004A0C58A5AC5A0DB79A2528095800002060F5B6D186ABBC094A0216000008589A800500000858021600002060690216000008589A800500000858021600002060095800008080A5095800002060690216000020600958000080802560010000029626600100808025D80858000080802560010000029626600100408D686868684EDBC50296800500008CD1F5D75F9F448BA0555F5F7FA1802560010000630C58056DF9502B5A029680050000941FB0FA56B40A8396802560010000A30C58852B5AB17550C012B00000E058048E29D904ACEA6A93FDFDA62702009844014BA0CCDAFAFAFAFAABA64D9B765C3C6FA20256FAA393871F7EB8DFCA4D636363F2C20B2F24279D7452D2D1D1D1F7D85B6FBD953D3FEEEBECEC4CAEBCF2CAACC573CF3EFBECE4D7BFFEF5903F239E1F5FB766CD9A615FCBFCF9F39365CB960D7A7D4B962CB182A506010030B91B3260F50B56B9F10E586D6D6D5930FAC10F7E908598458B1625E96BCA5A04A93CDC2C5CB830BBFDDA6BAF252B57AE4C2EB8E082E4DA6BAF4DF6EFDF9F1C3870A0EFFB9D78E289C965975D366C788AEFB763C78E61C3DEB9E79E9BBDAEB3CE3A2B79E9A597B2FBE2E7C57D713B7EAE80A506010010B0D63634345C3D30584D54C0DAB76F5FBF15A5E5CB97F7859C589D8AC7F2FB0A57AF5E7CF1C521BFDFC080F5F2CB2F67C1280F47B10A75D1451725B7DD765B5F588ADBF9F3172C5890AD743DF1C413D9CF8F3017A12F7F4DF1B8152C350800808035E48AD54407AC3CB8CC9C3933D9B66D5B76FB8D37DEE80B58F1E7F6EDDBFB9EFBF6DB6F67F7157B9D030356E1EA56B48F7DEC63C9673EF399A2AFE5D9679FCD82D725975C9285AC7BEFBD3739FDF4D3B3FBCE3BEFBCE4E9A79F1E71054CC0528300000216E31EB062352A82CB273EF189A4A9A9290B471170CE39E79C2CCCC4E3ADADAD59E0CABF66F7EEDD65AD600D6CC305AC3CBCC50AD6534F3D95BDB6087ED1E276BCAE575F7DB52FFC09586A10000093BBAA095879608A3015A12842CC473EF29141DB00E376BE4D7034012B7EA7AF7CE52BD9F738E38C33B2163F2B4E865137E078AABD7BF7F6FDCC086279B88AE017F76DD9B2C5164135080080C95D7506AC083403C3D4C68D1BFB9DD8A2F0F66802D69E3D7BFA42D4485B040BB72D2E5EBCB8DF56C338D985B308AA4100004CEEAA3660C5492E22CC7CF6B39FED3BE9447E2C569CA062CE9C39D9EDD89A77ACB7080E0C58F90A56BE8A15AB6B1B366C10B0D42000002677D519B0627529C24C1C6B5578F6C0BADE55AB0854038FDB2A7C7EDEE238ADDE3092DC7EFBEDD97D71728C085BD1F29074DA69A725679E7966763B5A9CC822BE264E173F52C0AA2BE11A5A02961A040010B098B08035DC0AD2C08BFDE6D7C1AA2B722C54AC78C563119A8A9D45B09C9FBF74E9D241F709586A10000093BB9A0B589A80050080C99D80A509586A100040C042C012B0D42000002677029680A506010030B913B034010B0000933B014B13B0D42000002677029680A506010030B913B0042C35080080C99D80A509586A100040C012B034014B0D02006072276009586A100000933B014B13B0000030B913B034014B0D02000858085802961A0400C0E44EC012B0D4200000267702962660A9410000933B014B13B0D42000002677029680A506010030B913B0042C35080080C99D80A509586A100040C012B0041B014B0D02006072276009586A100000933B014B13B0000030B913B034014B0D020008582677029680A506010030B913B0042C35080080C95DF56B6D6D156CAAA71D4803D61135080080C95D8D6A6F6FEFEEE9E9116EAAA0757575FD360D589BD52000002677356AC58A155F58B56AD5BB3B77EEFC40C899B895AB08572D2D2D6FA46DBA1A0400C0E4AE86A593FAAB9A9B9BD7C7F6B43806481BF716FFEE9B2773B8528300002677801A0400C0E40ED42000002677A006010030B903D4200080C91DA006010030B90335080080C91DA84100004CEE0035080080C91DA84100004CEE400D0200607207A8410000933B400D02006072076A100000933B5083000098DC016A1000C0E40E5083000098DC811A0400C0E40ED42000002677801A0400C0E40ED42000002677A006010030B903D4200080C91DA006010030B90335080080C91DA84100004CEE00350800607207A84100004CEE400D02006072076A500D02305A49921CB775EBD6C5EBD6ADFBB0B5B535696E6ED6C6B9B5B4B424EDEDEDEFA46D8677242677A0068DFBC67DA0864527BB7AF5EAA4A7A7273974E89036416DD7AE5D495B5BDBDEB4D39DEE5D8980056AD0B86FDC076A547C82A593AD9ACEF6507373F366EF4A042C5083C67DE33E50A3627B804EAE7A5ADAD11EF1AE44C0023568DC37EE03352AF602EBE0AAAAA335B146C0023568DC37EE0393BDA37DFFDDEE64EBFA27934D2D73B316B7E33E9DA38E16933B5083C67DCDB80F94D1D1EEDBD39574FCE181E42FCBEEEED7E2BE784C07A9A3C5E40ED4A0715F33EE032576B4DB37FD6E50279BB71D9B96EA2075B498DC811A34EE6BC67DA0D48E76F3CA878A76B4F1980E52478BC91DA841E3BE66DC074AEC683B9ABF5FB4A38DC774903A5A4CEE400D1AF735E33EA0A3D5D16272070858C67DE33E30BE1D6D9C3DA858471B8FE92075B498DC811A34EE6BC67DA0C48EB673CD63453BDA784C07A9A3C5E40ED4A0715F33EE032576B4BBBB36261D2F7E6FF03681F4BE784C07A9A3C5E40ED4A0715F33EE0375A55F7070DBCB0B0675B4719FCE51478BC91DA841E3BE66DC07CAE9680F1E4C3AFFF8F8E06D02E97DF1980E52474B457DAE777277B97F0A10B08CFBC67D609275B471C5F6BFAE692ABA173B1E7355771D2D15F3E9B4ED495B53EF9F57F9270101CBB86FDC072643477BF060D2DDB92279E5F7F715ED64F316CF89E7FA544B47CB987C2E6DBBD236ABE0EF11B2AC64818065DC37EE03B5DCD18EF4E9954FB574B454DCE57543AF58E5A1CB4A160858C67DE33E50AB1D6D299F5E0DF7A9960E53474B59F26D81979719BE0001CBB86FDC076AA1A31D6D279B371DA68E96924DABFBFB0AD58C119E2764C17815E5B469C745C04ADB2B69FB5F0D0D0DF7A4EDF21933669C69DC37EE1BF7815175B49A8E9671911F63757589CFCF439663B2E018BBEEBAEBFE5B6363E33FD7D7D7CF4CC3D5CFD3A0D592B69EDED612F7A5EDA678CE15575C71BC715F33EE4F4EB366CD3A25ADF9E9696B4ADBDAB475F77E0093B7F8FBDAB4AFF84DDA27CC48DB6955F1C277ECD8F1A9254B96FCEB2F7FF9CB8EFBEFBF7FDF1D77DCF1E10D37DCD0F7C26FB9E596C3DFFEF6B7773FF8E083ED8F3CF2C86DE92FFA0FFEBB75B43A5A6ADC8575A33BB62A42D93E210B2646AC62A5A1EAB2DE55AD85BDAB5C1FD4D26A9771DFB8CFC8D2C074555AD34BD37A3E3A20508DD8D2AF694EDBD5B11A3EAE2F3A4992E3D6AE5D7BCFA38F3EDA9D06A8E4273FF949F2DC73CF251B366C48BABABA92A3478F26B9DDBB77271B376E4C9E7FFEF9E4B1C71E4BD28075F4EEBBEFFEE3ECD9B33FE5BF5F47ABA3A5064DAB2B6D5B6031B60B4215A996D5AEF475FC63FA73EE32EE1BF719BDB4663F9DD6D1BA72435591B63E3E70199717DED6D636FB17BFF8C5BEDB6FBF3D59BC7871D2DDDD9D9463CF9E3DD99BF1EB5FFFFA913BEFBC734DFAE23FEAED2060E968A9117938BA7A8CDFE773421654B7F15EED4ABFD7C5BD9F9E3F33DC6E1FE3BE719F213EF99C36EDB8B4767E32D48AD59C3973B2CCB266CD9AE4CD37DF4C0E1C38906592C3870F677F5FB76E5DB650F4C0030F140B5A4DC76C075EAC5A2D5AB4E895D9B36727CF3CF34CDF8B1BAD58E58A55AD1B6FBCF1C8CD37DF3CC75B43C0D2D152E52EAEABEC31544EE10E35E658AE76C5F11F0513BACDF149BC71DFB8CFC86EB8E1867F1AB86A95E68BE4C9279F2C7B21E8F5D75F4FE6CF9F1F3BEE0686AC57E2E754F485A72FEEA34D4D4D3D77DD7557F6832B29BEDF37BFF9CD03B7DC72CB42C76709583A5AAA385C45189A5EE1EFEBC41730095462B52B7DDE0F064CE80EA4ED36E3BE719F613F98382FADBDB70A6B270E5DEAE9E919533E89439CE6CE9D3B30646DAFD8CEBB0857B1253096CD627BDFB110AB613FFAD18FF6DF7CF3CDCBC7FD8032014BD3D132BC7C3BDFF463F8FD9DF80226997257BBE280FC2207DCC796C1538CFBC67DFA8B15A5C27015AB56AB56ADEA772E88B15ABD7A75F67D2B1AB2625B60AC5C45B81AEB96C052B60CFEF0873F7C2FFD25E67BCB08583A5AAA44BE2D30B6F1FD97B4DDD4FBE7580CF57D6C1784296298D5AEE1CE76F64A0431E3BE719FBFEB3DE6AA6F5B609CC1FCB5D75E3B2619258ED11AB065F0953829CDA85F7C1C7315DB02DF7BEFBD643C4488BBF3CE3BDF4BFF91EEF1D611B074B45441B8CAB7054618FA9FF1B953EF9FA30D59C37D1F67178429AABEBEFE7F947046B3A3E984F2BBC67DE33ED9D6C09F14AE5C1DAB705518B20A2F431527BE18D50B6F6F6FBF254E6851E963AE4A39262BFD050EA4C9F063DE3E02968E960992879D7C5BE04DBDA1281943C82A0C57799B39E039F97644DB05610A49276BD3860B5669DB92B6FF93B64EE3BE715FBD64A762EF5BF18D6D81E321B60B0ED8BE5BDE581D5B037FFEF39FBF1F670B9C08CF3DF7DCBB69C87ACE5B48C0D2D13201A60D1172860A47E584ACA1BE7E7E91AFB75D10A6DE84F1B601A1AA3B8EBD8A8B9D0EDC8A64DC37EE4F75855B03E38416953CE66A24034E7CB1BEAC7347C44584E33A57C7FAB8ABE18EC79A3D7BF6CE7CBF3102968E967172615DF1EB5C8D36649513AE72B60BC2D40A584D695B9BB6FBE3D379D7C132EE33B4FAFAFAAB0AB7068EF56C81A339BB60E1F158F12148C92F7EDEBC79DD7141AE89B474E9D2384BC7BF7B2B09583A5AC649BE3D6F56996169B890359A7035F0F5085930C995F329B871DFB83FC53F8CE83BDB665CE76A222C5CB8B030603597F4C277ECD8F1A95B6EB9A5EC0B73555A9C12BEB1B1F1FFBA36968E5647CB78CC6FCA0833A586ACB184AB5CAC64EDAA734C1660DC37EE4F7171B982C263AF262AABC4AA59E1092FD2D774DA882F7EC99225FFFAF0C30F27D5E0DE7BEF5D1F4B8153F14D1489386D17EB6875B454B66686F0E9BAE2DB02471BB22A11AE0A4396EB64813ECCB86FDC9FD2EFFF34CC4CCF43CD9C39732634A3C425AC0A02D68C117FC1471F7D74D373CF3D571501EBA9A79E7A65D4A741AC71854B8F69C8BC5047ABA3A5323533447819695B60B921EBBF56305CE56C17047D9871DFB83FA5DFFFBDC72A66CF9BE84399222BE5AF257DBDBF19F117BCFFFEFBF76DD8B0A12A02D69FFFFCE7CE38E8732ABFD10ADAF2A192BD8E56474B793533446819CBCAD05021EB3F2A1CAE0AC3A0B30B8271DF786BDC9F92EFFFDE13C1648FAF59B36642334A5C17ABE0B58E9C55EEB8E38E0F27FAF8ABDC3BEFBCF37E9CAAD41BADDF39F7FB2DA1EA6875B4945733BD3E5DC1B03254C8AA74B82A0C5956B2C0B8AF19F7A7DCFB3F32417EFF9B6FBE39A119A5ABABABDF651546FC05E3A0ADF13C9FFC48E2857BA30DD996C712AA8E56474B793553F7FFAF3335AB823F3EB6050E5CB9FA8FDEFB2BCDC588C1B8AF19F7A7DCFBBFF0EF870F1F9ED07C123FBFF0F594F40B569312FEC1A774D3D15657F39EACEEF6C52F7E310F3F8F57705C186E05AB9C8B1197E367BDDFFF14C332546C0267DCD78CFB35D2AA2DA3D4DA0AD63E2B58835A7666C5FC9A19D5DAD12E59B22439FBECB38B3EFEEAABAF26AFBDF6DAA0FB63D2F8D4534F8DF8FDE3798D8D8D3EC9A2EC9AA9ABEC36BB528EC1AA74C8B28205A3EC238CFBE3DFCA1DAF5F78E185E4DC73CFB582650C1FF4FE2FBCFFC08103B5B582F5B5AF7DED50B51C83B573E7CE0EC760159D24D6555B477BE2892726975D7659D639C6E92B4F3DF5D4E43BDFF94EF6F7E860D7AE5D3BA8D37DE9A59792D6D6D6ACF3CD9FF7C4134F24CF3EFB6C767BC78E1D453BEC4B2FBD54474BD9353320A48C2564153B15FB506711AC54C88A7DE8FBEA1C830553216055FDB85F6AC02A365EC724F9820B2EC8DACC9933B379C099679E99B5B81D2DE604C3CD078CFB53670C2F3C06EBF5D75FAFAD63B0EEB9E79EB7ABE52C82E9847C95B3085EBFB6A1A1E1EA625779AFA68E363AC0A79F7EBAEF13A873CE39A7DF638B162DEAF7FC38034CFCB96BD7AE24FDFDFA05ACF83382D7703FEBF4D34FD7D15276CD1418CBF5A546BACE55A917232EC7B4B46D4FDB0CFFDB30A90356CD8CFBA5CE0D861BAFF7EFDF9F747676F67D405B18B0E254DCE79D779E152C6378FE9CDA3D8BE0DCB9735FAC96EB60CD9B376FE914BE0ED6709FBE576DC03AFFFCF38BAE60AD5CB9B26F7B607EDFF6EDDBB3DBD75E7B6DDF7D85B7F3AF19F889573C76FCF1C7EB6829BB660618CD76BB522F225CC990E5EC8130F90356CD8DFB23B552C7EB0852279D74D2A08075DA69A725D75C738D80650CCF9FD3771DACF8D0BEA6AE83F5D0430F7DF991471EF95B3504AC5B6FBD7569FC637BDBD54EC0CA57A9865BC18A4FABF2FB366EDC98FDFDACB3CE4A3EFFF9CFF76D0938E18413B2F035D4CF89AD86F1B511E0A2F3D6D13246E584AC52C3552543967005532060D5E2B83F522B75BC8E63B6A30D0C589FFCE427052C0A6B787A1E6AE6CC9933A1192516120A4E253FF2CE9259B366FDC3ECD9B30FEFDEBD7BA2AF8115C75FED8AD7E32D35B90256E17DF1A9557EBB700F76FC7DF5EAD5C3EEE78ED5ADB8ADA3A58221EBAA0A86AB4A84AC785DA3DDC60808585571FCD548E375FEC16BB40855D1F2B9447C5DB57D986ADC9F1869263825ADE32379B0D9B265CB8464949E9E9E3877C0DF0A02D66925FD02692A5CB974E9D2090D584D4D4DFF96BEE87FF776AAAD8055CA16C1C2E7C70AD6B66DDBB2DB6D6D6D4386AFA1B61BC4715AF9F37EFAD39FEA68A9840831BB8A8499D186ABB184AC3C5C59B90201ABE6025629E3758CFF575C7145D6863AC945CC25EEBAEBAEEC6B3B3A3A042CA28E97E6C1E657BFFAD5846494850B17F6BB1072C92F7EF6ECD99FFAEA57BF7A74A24E8178F4E8D1EDE90BFECF341DFEB3B7526D05ACFCC4140357B0E6CF9F3FE4F34F3EF9E4E4EDB7DFCE6EC7892E465AC18AFBE339F9DFE3842C71DF82050B74B4542A640DB59275D318C2D570216B6691E74EAB732A7610B06A386095325EC73C33DAB265CB860C588EC162A03874280F3737DE7863B69A349E6287DF4D37DD54B87A757559BFC037BEF18DB6893AD9C58F7FFCE3A7D217BDD8DBA8763BDA8101AB58E71B6FCEFC769C9A7DB815ACB86FA88E363E49C8035AE136031D2DA334D476C1C270349A7055CEF7B9B0EEEF2B69D3FD578080558B01ABDCF13A0F5A713B0E27C8C7FF58B58A136309580CA8E5BEB309CE9D3B775CAFDF1B3FAFF054F2659E58ABAEEEBAEBAEFBEF5FFEF2970F8DF779E6D3426A4B5FF0BEF4E77FCC5BA8763BDAD82A78C925970CFB9C383D7B61671C171E8EEB5CC4A75BF1F758D98AC7E26417679C714676F1E262DF6BF9F2E5D9D74CF4BF878E765285AC81C73E45189A5937F6EB590DF77DF26D8AB60582805573016B2CE3F5DEBD7BFBC6FF871F7ED8858629EA4B5FFAD2E70AAF99B56AD5AA71C928B1B3AAF0E73634348C6E97496363E39D77DD75D707E3B55570FFFEFD9BD29FB9297DD1FFE2ED33793EC99A4A4D473BE942D6789EBDCFD90241C032EE1BF729AD9E7F96079D1B6EB8210B3FC7FABA573366CCF85B41C01ADB65A46EBEF9E6050F3EF8E0310F59478F1E7D7DF6ECD92BD217FCB8B78D8E56474B9518AF1525670B0401CBB86FDCA744B135AF70AB6084AC6375F1E1085737DD74D38705E1EA95EBAEBBEE1FC7FC0BA4C1E785EF7EF7BBEF1DAB90152B5769905B19C75D392DBB8E56474B1586AC63197EF2EF6FE50A042CE3BE719F12A5A1EA9FD2BAEE2C0C59B15DB092C764C5CAD88095ABED69FB68C552626363E3AFEEBCF3CEF72A7D4C561C73D5BB2DF071E14A47ABA3A54A1DABED82F9B6402B57206019F78DFB945FD71F2D0C59F9892FC67A76C1385BE080135A54365C15AAAFAFBF234D87EF2F5AB468CFE1C387C77C2AF6DEB305EE73CC958E5647CB140C5971B6C0EE3A2B57206019F78DFB8C5AEF4AD6DAC23014A7707FF2C92793EEEEEEB22F221C67BB2C3C157BBE2DF09884AB5C9C5DB0A1A1E17FA73FF8DDC58B176F4913DE91725EF83BEFBCD31117114EBFC76BB12530FDF33C6F0D1DAD8E961A51A9ED82D3842B10B08CFBC67D2A2376DBD5D7D7FF624028CADA7DF7DD979DFE3F8ED18A9D78F92251FCD9D5D5951D63F5FCF3CF6717B66E6C6CFCDB10DFA369CCC75C952AFD253E91B6DFA42FE4BD6F7DEB5B1BE6CF9FBFE14F7FFAD396B7DE7A6B7F419EDA17816AEDDAB5ABE6CD9BB7F4D65B6F8DAB2FEF4A43D5332E22ACA3D5D152A3C6BA92957FBDEB5C818065DC37EE5341BDA7705F3B54D01A455B3FEA53B18F551C37D5FBCBC4E912E34415DBD276A4E0C575F7FEA24D71F565C759E96875B44CA29075F928BECED90241C032EE1BF739862273A435BF74402629A9A5A1AA396D57977D1161042C4D474B4542563961C9D90241C032EE1BF71947B366CD3A250D5BD7C7424FEF824FF78040952D04C5AEBC3454CD8843A1FCABA1A3D5D132B14ABD4E96B305828065DC37EE033A5A4D474B89216BB8F034ADEED89CE21D10B034E33EA0A3D5D1322915DB2E78719DB305828065DC37EE033A5A4D47CBA84256E14A551EBA66F8A70101CBB86FDC0774B49A8E96D187AC9FD5D91608029671DFB80FE868351D2D637679EF44CE092D40C032EE1BF7011DADA6A3C5440ED4A5715F33EE8380A5E968319103042CCDB80FE86875B498C801EAD2B86FDC0774B49A8E16010BD4A571DFB80F08589A8E1613395097C67DCDB80FE86875B498C801029666DC0774B43A5A4CE4007569DC37EE033A5A4D478B8005EAD2B8AF19F741C0D274B498C801029666DC0774B43A5A4CE4007569DC37EE033A5A1DAD77250216A84BE3BE711FA851ADADAD3AB8EA6907D28EF68877250216A84BE3BE711FA851EDEDEDDD3D3D3D3AB92A685D5D5DBF4D3BDACDDE950858A02E8DFBC67DA046AD58B1E20BAB56AD7A77E7CE9D1FE8EC26EE13ACE8645B5A5ADE48DB74EF4A042C5097C67DE33E50C3D2E2BEAAB9B9797D2C53C75E606DDC5BFCBB6FD6C9226081BA34EE1BF7010013395097000098C801EA1200C0440E5097000098C881BA0400C0440ED4250000267280BA0400309103D42500002672A02E0100309103D4250080891CA02E010030910375090080891CA84B00004CE400750900602207A84B00004CE4405D0200602207A84B00001339405D020098C8F9570075090080891CA84B00004CE400750900602207A84B00004CE4405D0200602207EA1200001339405D020098C801EA12000013395097000098C801EA1200C0440E5097000098C881BA0400C0440ED4250000267280BA0400309103D42500002672A02E010030910375090080891CA02E01004CE40075090080891CA84B00004CE400750900602207A84B00004CE4405D0200602207EA1200001339405D020098C801EA12000013395097000098C881BA0400C0440E50970000267280BA0400C0440ED4250000267280BA0400309103D42500002672A02E010030910375090080891CA02E01004CE40075090080891CA84B00004CE400750900602207A84B0000133913395097000098C881BA0400C0446EF24892E4B8AD5BB72E5EB76EDD87ADADAD497373B336CEADA5A525696F6F7F276D33D42500002672352CC2D5EAD5AB939E9E9EE4D0A143DA04B55DBB76256D6D6D7BD3B0355D5D0200602257A362E54AB8AA9A9075A8B9B979B3BA0400C044AE46C5B640E1A67A5A1AB08EA84B00004CE46A541C0324D85455C04AD42500002672933C60BDFF6E77B275FD93C9A696B9598BDB719F502460A94B0000018B3202D6BE3D5D49C71F1E48FEB2ECEE7E2DEE8BC70423014B5D020008589418B0B66FFADDA07095B71D9B960A460296BA040010B02835606D5EF950D180158F09460296BA040010B028316075347FBF68C08AC70423014B5D0200085808580296BA0400C0446E7C03569C35B058C08AC70423014B5D020008589418B03AD73C563460C563829180A52E0100042C4A0C58BBBB36261D2F7E6FF0F6C0F4BE784C3012B0D425008080455DE9171ADEF6F28241012BEE138A042C7509002060514EC03A7830E9FCE3E383B707A6F7C563829180A52E0100042C4A0858FBF674257F5DD354F418AC782C9E231C0958EA1200C0444EC02A16B00E1E4CBA3B5724AFFCFEBEA2E12A6FF19C78AED52C014B5D020098C8095865AE5A59CD12B0D425008080458901AB9455ABE156B30425014B5D020098C80958BD6DB4E12A6F829280A52E01004CE4042C4DC05297000002967F05014BC05297000098C809589A80050080899C80A50958EA120040C042C012B0D42500002672029680A52E0100309113B034010B00001339014B13B0D42500808085802560A94B00004CE4042C014B5D020060222760690296BA0400309113B0041B014B5D0200602227600958EA1200001339014B13B000003091AB110D0D0DCD69BB58C012B0D4250000267215F877891641ABBEBEFE42014BC05297000098C88D316015B4E543AD6809580296BA0400C044AEFC80D5B7A25518B4042C014B5D0200602237CA8055B8A2155B07052C014B5D0200504E90D08669025675B5C9F4DED23B0100301582E7FAFAFAFAABA64D9B765C3CAFDA03D68B2FBE1813F564FFFEFDC9B265CB92993367262FBCF04272E5955726B366CDB2820500004C48C0EA17AC72D51EB0225CCD9B372F0B58070E1CE877FFBDF7DEDBF7F7B7DF7E3BB9F4D24BB3F0B570E1C2E4A28B2ECA7EEFF87B1ECA162C58909C70C2090216000030EA80B5B6A1A1E1EA81C1AA1602D692254BFAB63046A09A33674EDFED6BAEB966D0F32384C563B1D2953FEF89279EC8FE8C9015C1EBECB3CF16B0000080B203D6902B56B512B0366EDC9805A3679F7DB6DF6A55DC5EBE7C79B268D1A2ECF6CA952B07AD78C56A557EBBA3A323FBF3E9A79F4EDE7AEBADECF6F6EDDB052C0000A0F2AA3560EDD9B3270B596BD7AE4DCE3FFFFC2C289D7CF2C9D9DFF3E7BCF1C61B59608A95AEBD7BF766C12AFE3E7FFEFCA4A9A929BBBD78F1622B580000C0D40E58D1225445688AF0F4F2CB2F276BD6ACC9FE9EB7E38F3F3E0B53F9F3F7EDDB9785A9383146BE8295AF5AC50A563CDED9D92960010000532F6045308AB67AF5EAEC0417718C557E7F6C112CF635F916C1085AF9AA56AC5E5D76D965D94A96800500004CB98055783C569C21B03044150B58A79E7A6AB6A5B0ADAD2D5BF9CA9F1F2B584ED30E00004CC980951F5FF5F18F7F3CD9B66D5BBF6B60C5FDD75E7B6DDFED08535BB66CC96E9F7BEEB9D9B6C00864F969DBEB7A8FC1CA6FC78933042C000060CA04AC81ADF01A58C55A1C6355CEF3052C0000604A06ACA9D2042C000010B034010B000010B0042C000040C012B0000000014B13B0000040C0D2042C000040C012B0000000014BC0020000042C4DC0020000014B13B0000000014BC0020000042C4DC0020000014B13B0000000014BC0020000042C010B000010B034010B0000042C4DC0020000042C010B000010B0042C000040C0D2042C000010B034010B000010B0042C000040C0D2042C000010B034010B000010B0042C000040C012B00000806AD6DADA2AD8544F3B9006AC23DE95000050A3DADBDBBB7B7A7A849B2A685D5D5DBF4D03D666EF4A0000A8512B56ACF8C2AA55ABDEDDB973E70742CEC4AD5C45B86A696979236DD3BD2B0100A086A593FAAB9A9B9BD7C7F6B43806481BF716FFEE9B852B000000000000000000000000000000000000000000000000000000000000A0A6FD3F848485A164B590560000000049454E44AE426082, 1);

-- ----------------------------
-- Table structure for act_ge_property
-- ----------------------------
DROP TABLE IF EXISTS `act_ge_property`;
CREATE TABLE `act_ge_property`  (
  `NAME_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `VALUE_` varchar(300) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`NAME_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ge_property
-- ----------------------------
INSERT INTO `act_ge_property` VALUES ('batch.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('cfg.execution-related-entities-count', 'true', 1);
INSERT INTO `act_ge_property` VALUES ('cfg.task-related-entities-count', 'true', 1);
INSERT INTO `act_ge_property` VALUES ('common.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('entitylink.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('eventsubscription.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('identitylink.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('job.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('next.dbid', '7501', 4);
INSERT INTO `act_ge_property` VALUES ('schema.history', 'create(6.8.0.0)', 1);
INSERT INTO `act_ge_property` VALUES ('schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('task.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('variable.schema.version', '6.8.0.0', 1);

-- ----------------------------
-- Table structure for act_hi_actinst
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_actinst`;
CREATE TABLE `act_hi_actinst`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT 1,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `ACT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CALL_PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ACT_NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ACT_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `ASSIGNEE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NOT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `TRANSACTION_ORDER_` int(11) NULL DEFAULT NULL,
  `DURATION_` bigint(20) NULL DEFAULT NULL,
  `DELETE_REASON_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_ACT_INST_START`(`START_TIME_`) USING BTREE,
  INDEX `ACT_IDX_HI_ACT_INST_END`(`END_TIME_`) USING BTREE,
  INDEX `ACT_IDX_HI_ACT_INST_PROCINST`(`PROC_INST_ID_`, `ACT_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_ACT_INST_EXEC`(`EXECUTION_ID_`, `ACT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_actinst
-- ----------------------------
INSERT INTO `act_hi_actinst` VALUES ('2533', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Event_0nbd6es', NULL, NULL, '开始', 'startEvent', NULL, '2025-09-30 10:28:59.182', '2025-09-30 10:28:59.182', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2534', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Flow_09hvkbs', NULL, NULL, NULL, 'sequenceFlow', NULL, '2025-09-30 10:28:59.182', '2025-09-30 10:28:59.182', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2535', 2, 'flow_udrsudec:3:2524', '2525', '2532', 'Activity_0of3hco', '2536', NULL, '申请人', 'userTask', NULL, '2025-09-30 10:28:59.182', '2025-09-30 10:28:59.241', 3, 59, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2539', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Flow_1pq5ice', NULL, NULL, NULL, 'sequenceFlow', NULL, '2025-09-30 10:28:59.242', '2025-09-30 10:28:59.242', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2540', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Gateway_1dkwzin', NULL, NULL, '请假天数判断', 'exclusiveGateway', NULL, '2025-09-30 10:28:59.243', '2025-09-30 10:28:59.244', 2, 1, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2541', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Flow_1btfy8j', NULL, NULL, '大于等于3天', 'sequenceFlow', NULL, '2025-09-30 10:28:59.245', '2025-09-30 10:28:59.245', 3, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2542', 2, 'flow_udrsudec:3:2524', '2525', '2532', 'Activity_08dpyve', '2543', NULL, '董事长', 'userTask', '12', '2025-09-30 10:28:59.245', '2025-09-30 10:42:55.149', 4, 835904, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2547', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Flow_07xojag', NULL, NULL, NULL, 'sequenceFlow', NULL, '2025-09-30 10:42:55.149', '2025-09-30 10:42:55.149', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2548', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Activity_1437fve', '2549', NULL, '人力', 'userTask', NULL, '2025-09-30 10:42:55.150', NULL, 2, NULL, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2562', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Event_0nbd6es', NULL, NULL, '开始', 'startEvent', NULL, '2025-09-30 13:48:24.252', '2025-09-30 13:48:24.253', 1, 1, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2563', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Flow_09hvkbs', NULL, NULL, NULL, 'sequenceFlow', NULL, '2025-09-30 13:48:24.253', '2025-09-30 13:48:24.253', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2564', 2, 'flow_udrsudec:4:2553', '2554', '2561', 'Activity_0of3hco', '2565', NULL, '申请人', 'userTask', NULL, '2025-09-30 13:48:24.253', '2025-09-30 13:48:24.319', 3, 66, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2568', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Flow_1pq5ice', NULL, NULL, NULL, 'sequenceFlow', NULL, '2025-09-30 13:48:24.319', '2025-09-30 13:48:24.319', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2569', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Gateway_1dkwzin', NULL, NULL, '请假天数判断', 'exclusiveGateway', NULL, '2025-09-30 13:48:24.320', '2025-09-30 13:48:24.320', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2570', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Flow_1q27k5g', NULL, NULL, '小于等于3天', 'sequenceFlow', NULL, '2025-09-30 13:48:24.320', '2025-09-30 13:48:24.320', 3, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('2571', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Activity_13xd1fq', '2572', NULL, '项目经理', 'userTask', '10', '2025-09-30 13:48:24.321', NULL, 4, NULL, NULL, '');

-- ----------------------------
-- Table structure for act_hi_attachment
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_attachment`;
CREATE TABLE `act_hi_attachment`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `URL_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CONTENT_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TIME_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_attachment
-- ----------------------------

-- ----------------------------
-- Table structure for act_hi_comment
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_comment`;
CREATE TABLE `act_hi_comment`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TIME_` datetime(3) NOT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ACTION_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `MESSAGE_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `FULL_MSG_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_comment
-- ----------------------------
INSERT INTO `act_hi_comment` VALUES ('2537', '1', '2025-09-30 10:28:59.221', '3', '2536', '2525', 'AddComment', 'weinayu发起流程申请', 0x7765696E617975E58F91E8B5B7E6B581E7A88BE794B3E8AFB7);
INSERT INTO `act_hi_comment` VALUES ('2546', '1', '2025-09-30 10:42:55.129', NULL, '2543', '2525', 'AddComment', '同意', 0xE5908CE6848F);
INSERT INTO `act_hi_comment` VALUES ('2566', '1', '2025-09-30 13:48:24.299', '3', '2565', '2554', 'AddComment', 'weinayu发起流程申请', 0x7765696E617975E58F91E8B5B7E6B581E7A88BE794B3E8AFB7);

-- ----------------------------
-- Table structure for act_hi_detail
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_detail`;
CREATE TABLE `act_hi_detail`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ACT_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `VAR_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `TIME_` datetime(3) NOT NULL,
  `BYTEARRAY_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DOUBLE_` double NULL DEFAULT NULL,
  `LONG_` bigint(20) NULL DEFAULT NULL,
  `TEXT_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TEXT2_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_DETAIL_PROC_INST`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_DETAIL_ACT_INST`(`ACT_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_DETAIL_TIME`(`TIME_`) USING BTREE,
  INDEX `ACT_IDX_HI_DETAIL_NAME`(`NAME_`) USING BTREE,
  INDEX `ACT_IDX_HI_DETAIL_TASK_ID`(`TASK_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_detail
-- ----------------------------

-- ----------------------------
-- Table structure for act_hi_entitylink
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_entitylink`;
CREATE TABLE `act_hi_entitylink`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `LINK_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PARENT_ELEMENT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REF_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REF_SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REF_SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ROOT_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ROOT_SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HIERARCHY_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_ENT_LNK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_ENT_LNK_REF_SCOPE`(`REF_SCOPE_ID_`, `REF_SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_ENT_LNK_ROOT_SCOPE`(`ROOT_SCOPE_ID_`, `ROOT_SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_ENT_LNK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_entitylink
-- ----------------------------

-- ----------------------------
-- Table structure for act_hi_identitylink
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_identitylink`;
CREATE TABLE `act_hi_identitylink`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `GROUP_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_USER`(`USER_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_TASK`(`TASK_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_PROCINST`(`PROC_INST_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_identitylink
-- ----------------------------
INSERT INTO `act_hi_identitylink` VALUES ('2526', NULL, 'starter', '3', NULL, '2025-09-30 10:28:59.182', '2525', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('2538', NULL, 'participant', '3', NULL, '2025-09-30 10:28:59.236', '2525', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('2544', NULL, 'assignee', '12', '2543', '2025-09-30 10:28:59.246', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('2545', NULL, 'participant', '12', NULL, '2025-09-30 10:28:59.246', '2525', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('2555', NULL, 'starter', '3', NULL, '2025-09-30 13:48:24.246', '2554', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('2567', NULL, 'participant', '3', NULL, '2025-09-30 13:48:24.315', '2554', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('2573', NULL, 'assignee', '10', '2572', '2025-09-30 13:48:24.321', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('2574', NULL, 'participant', '10', NULL, '2025-09-30 13:48:24.321', '2554', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for act_hi_procinst
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_procinst`;
CREATE TABLE `act_hi_procinst`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT 1,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `BUSINESS_KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `START_TIME_` datetime(3) NOT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `DURATION_` bigint(20) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `START_ACT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `END_ACT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUPER_PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DELETE_REASON_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CALLBACK_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CALLBACK_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROPAGATED_STAGE_INST_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `BUSINESS_STATUS_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `PROC_INST_ID_`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_PRO_INST_END`(`END_TIME_`) USING BTREE,
  INDEX `ACT_IDX_HI_PRO_I_BUSKEY`(`BUSINESS_KEY_`) USING BTREE,
  INDEX `ACT_IDX_HI_PRO_SUPER_PROCINST`(`SUPER_PROCESS_INSTANCE_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_procinst
-- ----------------------------
INSERT INTO `act_hi_procinst` VALUES ('2525', 1, '2525', NULL, 'flow_udrsudec:3:2524', '2025-09-30 10:28:59.182', NULL, NULL, '3', 'Event_0nbd6es', NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_procinst` VALUES ('2554', 1, '2554', NULL, 'flow_udrsudec:4:2553', '2025-09-30 13:48:24.245', NULL, NULL, '3', 'Event_0nbd6es', NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for act_hi_taskinst
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_taskinst`;
CREATE TABLE `act_hi_taskinst`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT 1,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_DEF_KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROPAGATED_STAGE_INST_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PARENT_TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `OWNER_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ASSIGNEE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NOT NULL,
  `CLAIM_TIME_` datetime(3) NULL DEFAULT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `DURATION_` bigint(20) NULL DEFAULT NULL,
  `DELETE_REASON_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PRIORITY_` int(11) NULL DEFAULT NULL,
  `DUE_DATE_` datetime(3) NULL DEFAULT NULL,
  `FORM_KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  `LAST_UPDATED_TIME_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_TASK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_TASK_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_TASK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_TASK_INST_PROCINST`(`PROC_INST_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_taskinst
-- ----------------------------
INSERT INTO `act_hi_taskinst` VALUES ('2536', 2, 'flow_udrsudec:3:2524', NULL, 'Activity_0of3hco', '2525', '2532', NULL, NULL, NULL, NULL, NULL, '申请人', NULL, NULL, NULL, NULL, '2025-09-30 10:28:59.182', NULL, '2025-09-30 10:28:59.237', 55, NULL, 50, NULL, NULL, NULL, '', '2025-09-30 10:28:59.237');
INSERT INTO `act_hi_taskinst` VALUES ('2543', 2, 'flow_udrsudec:3:2524', NULL, 'Activity_08dpyve', '2525', '2532', NULL, NULL, NULL, NULL, NULL, '董事长', NULL, NULL, NULL, '12', '2025-09-30 10:28:59.246', NULL, '2025-09-30 10:42:55.145', 835899, NULL, 50, NULL, NULL, NULL, '', '2025-09-30 10:42:55.145');
INSERT INTO `act_hi_taskinst` VALUES ('2549', 1, 'flow_udrsudec:3:2524', NULL, 'Activity_1437fve', '2525', '2532', NULL, NULL, NULL, NULL, NULL, '人力', NULL, NULL, NULL, NULL, '2025-09-30 10:42:55.150', NULL, NULL, NULL, NULL, 50, NULL, NULL, NULL, '', '2025-09-30 10:42:55.151');
INSERT INTO `act_hi_taskinst` VALUES ('2565', 2, 'flow_udrsudec:4:2553', NULL, 'Activity_0of3hco', '2554', '2561', NULL, NULL, NULL, NULL, NULL, '申请人', NULL, NULL, NULL, NULL, '2025-09-30 13:48:24.253', NULL, '2025-09-30 13:48:24.316', 63, NULL, 50, NULL, NULL, NULL, '', '2025-09-30 13:48:24.316');
INSERT INTO `act_hi_taskinst` VALUES ('2572', 1, 'flow_udrsudec:4:2553', NULL, 'Activity_13xd1fq', '2554', '2561', NULL, NULL, NULL, NULL, NULL, '项目经理', NULL, NULL, NULL, '10', '2025-09-30 13:48:24.321', NULL, NULL, NULL, NULL, 50, NULL, NULL, NULL, '', '2025-09-30 13:48:24.321');

-- ----------------------------
-- Table structure for act_hi_tsk_log
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_tsk_log`;
CREATE TABLE `act_hi_tsk_log`  (
  `ID_` bigint(20) NOT NULL AUTO_INCREMENT,
  `TYPE_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `TIME_STAMP_` timestamp(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  `USER_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DATA_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_tsk_log
-- ----------------------------

-- ----------------------------
-- Table structure for act_hi_varinst
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_varinst`;
CREATE TABLE `act_hi_varinst`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT 1,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `VAR_TYPE_` varchar(100) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `BYTEARRAY_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DOUBLE_` double NULL DEFAULT NULL,
  `LONG_` bigint(20) NULL DEFAULT NULL,
  `TEXT_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TEXT2_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_UPDATED_TIME_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_PROCVAR_NAME_TYPE`(`NAME_`, `VAR_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_VAR_SCOPE_ID_TYPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_VAR_SUB_ID_TYPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_PROCVAR_PROC_INST`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_PROCVAR_TASK_ID`(`TASK_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_PROCVAR_EXE`(`EXECUTION_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_varinst
-- ----------------------------
INSERT INTO `act_hi_varinst` VALUES ('2528', 2, '2525', '2525', NULL, 'formJson', 'serializable', NULL, NULL, NULL, '2529', NULL, NULL, NULL, NULL, '2025-09-30 10:28:59.182', '2025-09-30 10:42:55.142');
INSERT INTO `act_hi_varinst` VALUES ('2530', 2, '2525', '2525', NULL, 'vacation_day', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '8', NULL, '2025-09-30 10:28:59.182', '2025-09-30 10:42:55.138');
INSERT INTO `act_hi_varinst` VALUES ('2531', 1, '2525', '2525', NULL, 'INITIATOR', 'long', NULL, NULL, NULL, NULL, NULL, 3, '3', NULL, '2025-09-30 10:28:59.182', '2025-09-30 10:28:59.236');
INSERT INTO `act_hi_varinst` VALUES ('2557', 1, '2554', '2554', NULL, 'formJson', 'serializable', NULL, NULL, NULL, '2558', NULL, NULL, NULL, NULL, '2025-09-30 13:48:24.252', '2025-09-30 13:48:24.309');
INSERT INTO `act_hi_varinst` VALUES ('2559', 1, '2554', '2554', NULL, 'vacation_day', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL, '2025-09-30 13:48:24.252', '2025-09-30 13:48:24.313');
INSERT INTO `act_hi_varinst` VALUES ('2560', 1, '2554', '2554', NULL, 'INITIATOR', 'long', NULL, NULL, NULL, NULL, NULL, 3, '3', NULL, '2025-09-30 13:48:24.252', '2025-09-30 13:48:24.314');

-- ----------------------------
-- Table structure for act_id_bytearray
-- ----------------------------
DROP TABLE IF EXISTS `act_id_bytearray`;
CREATE TABLE `act_id_bytearray`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `BYTES_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_id_bytearray
-- ----------------------------

-- ----------------------------
-- Table structure for act_id_group
-- ----------------------------
DROP TABLE IF EXISTS `act_id_group`;
CREATE TABLE `act_id_group`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_id_group
-- ----------------------------

-- ----------------------------
-- Table structure for act_id_info
-- ----------------------------
DROP TABLE IF EXISTS `act_id_info`;
CREATE TABLE `act_id_info`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `USER_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `VALUE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PASSWORD_` longblob NULL,
  `PARENT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_id_info
-- ----------------------------

-- ----------------------------
-- Table structure for act_id_membership
-- ----------------------------
DROP TABLE IF EXISTS `act_id_membership`;
CREATE TABLE `act_id_membership`  (
  `USER_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `GROUP_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`USER_ID_`, `GROUP_ID_`) USING BTREE,
  INDEX `ACT_FK_MEMB_GROUP`(`GROUP_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_MEMB_GROUP` FOREIGN KEY (`GROUP_ID_`) REFERENCES `act_id_group` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_MEMB_USER` FOREIGN KEY (`USER_ID_`) REFERENCES `act_id_user` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_id_membership
-- ----------------------------

-- ----------------------------
-- Table structure for act_id_priv
-- ----------------------------
DROP TABLE IF EXISTS `act_id_priv`;
CREATE TABLE `act_id_priv`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_UNIQ_PRIV_NAME`(`NAME_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_id_priv
-- ----------------------------

-- ----------------------------
-- Table structure for act_id_priv_mapping
-- ----------------------------
DROP TABLE IF EXISTS `act_id_priv_mapping`;
CREATE TABLE `act_id_priv_mapping`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `PRIV_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `GROUP_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_FK_PRIV_MAPPING`(`PRIV_ID_`) USING BTREE,
  INDEX `ACT_IDX_PRIV_USER`(`USER_ID_`) USING BTREE,
  INDEX `ACT_IDX_PRIV_GROUP`(`GROUP_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_PRIV_MAPPING` FOREIGN KEY (`PRIV_ID_`) REFERENCES `act_id_priv` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_id_priv_mapping
-- ----------------------------

-- ----------------------------
-- Table structure for act_id_property
-- ----------------------------
DROP TABLE IF EXISTS `act_id_property`;
CREATE TABLE `act_id_property`  (
  `NAME_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `VALUE_` varchar(300) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`NAME_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_id_property
-- ----------------------------
INSERT INTO `act_id_property` VALUES ('schema.version', '6.8.0.0', 1);

-- ----------------------------
-- Table structure for act_id_token
-- ----------------------------
DROP TABLE IF EXISTS `act_id_token`;
CREATE TABLE `act_id_token`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `TOKEN_VALUE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TOKEN_DATE_` timestamp(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  `IP_ADDRESS_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `USER_AGENT_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TOKEN_DATA_` varchar(2000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_id_token
-- ----------------------------

-- ----------------------------
-- Table structure for act_id_user
-- ----------------------------
DROP TABLE IF EXISTS `act_id_user`;
CREATE TABLE `act_id_user`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `FIRST_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `LAST_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DISPLAY_NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EMAIL_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PWD_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PICTURE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_id_user
-- ----------------------------

-- ----------------------------
-- Table structure for act_procdef_info
-- ----------------------------
DROP TABLE IF EXISTS `act_procdef_info`;
CREATE TABLE `act_procdef_info`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `INFO_JSON_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_UNIQ_INFO_PROCDEF`(`PROC_DEF_ID_`) USING BTREE,
  INDEX `ACT_IDX_INFO_PROCDEF`(`PROC_DEF_ID_`) USING BTREE,
  INDEX `ACT_FK_INFO_JSON_BA`(`INFO_JSON_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_INFO_JSON_BA` FOREIGN KEY (`INFO_JSON_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_INFO_PROCDEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_procdef_info
-- ----------------------------

-- ----------------------------
-- Table structure for act_re_deployment
-- ----------------------------
DROP TABLE IF EXISTS `act_re_deployment`;
CREATE TABLE `act_re_deployment`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  `DEPLOY_TIME_` timestamp(3) NULL DEFAULT NULL,
  `DERIVED_FROM_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DERIVED_FROM_ROOT_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ENGINE_VERSION_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_re_deployment
-- ----------------------------
INSERT INTO `act_re_deployment` VALUES ('2521', '项目经理', NULL, NULL, '', '2025-09-30 10:28:32.969', NULL, NULL, '2521', NULL);
INSERT INTO `act_re_deployment` VALUES ('2550', '请假申请', NULL, NULL, '', '2025-09-30 13:46:24.917', NULL, NULL, '2550', NULL);
INSERT INTO `act_re_deployment` VALUES ('5001', 'flow_mmjzmuzc', NULL, NULL, '', '2025-11-13 15:42:15.326', NULL, NULL, '5001', NULL);
INSERT INTO `act_re_deployment` VALUES ('5005', 'flow_mmjzmuzc', NULL, NULL, '', '2025-11-13 15:46:08.341', NULL, NULL, '5005', NULL);

-- ----------------------------
-- Table structure for act_re_model
-- ----------------------------
DROP TABLE IF EXISTS `act_re_model`;
CREATE TABLE `act_re_model`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LAST_UPDATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `VERSION_` int(11) NULL DEFAULT NULL,
  `META_INFO_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EDITOR_SOURCE_VALUE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EDITOR_SOURCE_EXTRA_VALUE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_FK_MODEL_SOURCE`(`EDITOR_SOURCE_VALUE_ID_`) USING BTREE,
  INDEX `ACT_FK_MODEL_SOURCE_EXTRA`(`EDITOR_SOURCE_EXTRA_VALUE_ID_`) USING BTREE,
  INDEX `ACT_FK_MODEL_DEPLOYMENT`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_MODEL_DEPLOYMENT` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_re_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_MODEL_SOURCE` FOREIGN KEY (`EDITOR_SOURCE_VALUE_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_MODEL_SOURCE_EXTRA` FOREIGN KEY (`EDITOR_SOURCE_EXTRA_VALUE_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_re_model
-- ----------------------------

-- ----------------------------
-- Table structure for act_re_procdef
-- ----------------------------
DROP TABLE IF EXISTS `act_re_procdef`;
CREATE TABLE `act_re_procdef`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `VERSION_` int(11) NOT NULL,
  `DEPLOYMENT_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DGRM_RESOURCE_NAME_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HAS_START_FORM_KEY_` tinyint(4) NULL DEFAULT NULL,
  `HAS_GRAPHICAL_NOTATION_` tinyint(4) NULL DEFAULT NULL,
  `SUSPENSION_STATE_` int(11) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  `ENGINE_VERSION_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DERIVED_FROM_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DERIVED_FROM_ROOT_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DERIVED_VERSION_` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_UNIQ_PROCDEF`(`KEY_`, `VERSION_`, `DERIVED_VERSION_`, `TENANT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_re_procdef
-- ----------------------------
INSERT INTO `act_re_procdef` VALUES ('flow_971gbu2s:1:5004', 2, NULL, 'flow_mmjzmuzc', 'flow_971gbu2s', 1, '5001', 'flow_mmjzmuzc.bpmn', 'flow_mmjzmuzc.flow_971gbu2s.png', NULL, 0, 1, 1, '', NULL, NULL, NULL, 0);
INSERT INTO `act_re_procdef` VALUES ('flow_971gbu2s:2:5008', 2, NULL, 'flow_mmjzmuzc', 'flow_971gbu2s', 2, '5005', 'flow_mmjzmuzc.bpmn', 'flow_mmjzmuzc.flow_971gbu2s.png', NULL, 0, 1, 1, '', NULL, NULL, NULL, 0);
INSERT INTO `act_re_procdef` VALUES ('flow_udrsudec:3:2524', 3, NULL, '项目经理', 'flow_udrsudec', 3, '2521', '项目经理.bpmn', '项目经理.flow_udrsudec.png', NULL, 0, 1, 2, '', NULL, NULL, NULL, 0);
INSERT INTO `act_re_procdef` VALUES ('flow_udrsudec:4:2553', 2, NULL, '请假申请', 'flow_udrsudec', 4, '2550', '请假申请.bpmn', '请假申请.flow_udrsudec.png', NULL, 0, 1, 1, '', NULL, NULL, NULL, 0);

-- ----------------------------
-- Table structure for act_ru_actinst
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_actinst`;
CREATE TABLE `act_ru_actinst`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT 1,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `ACT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CALL_PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ACT_NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ACT_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `ASSIGNEE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NOT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `DURATION_` bigint(20) NULL DEFAULT NULL,
  `TRANSACTION_ORDER_` int(11) NULL DEFAULT NULL,
  `DELETE_REASON_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_START`(`START_TIME_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_END`(`END_TIME_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_PROC`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_PROC_ACT`(`PROC_INST_ID_`, `ACT_ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_EXEC`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_EXEC_ACT`(`EXECUTION_ID_`, `ACT_ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_TASK`(`TASK_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_actinst
-- ----------------------------
INSERT INTO `act_ru_actinst` VALUES ('2533', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Event_0nbd6es', NULL, NULL, '开始', 'startEvent', NULL, '2025-09-30 10:28:59.182', '2025-09-30 10:28:59.182', 0, 1, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2534', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Flow_09hvkbs', NULL, NULL, NULL, 'sequenceFlow', NULL, '2025-09-30 10:28:59.182', '2025-09-30 10:28:59.182', 0, 2, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2535', 2, 'flow_udrsudec:3:2524', '2525', '2532', 'Activity_0of3hco', '2536', NULL, '申请人', 'userTask', NULL, '2025-09-30 10:28:59.182', '2025-09-30 10:28:59.241', 59, 3, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2539', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Flow_1pq5ice', NULL, NULL, NULL, 'sequenceFlow', NULL, '2025-09-30 10:28:59.242', '2025-09-30 10:28:59.242', 0, 1, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2540', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Gateway_1dkwzin', NULL, NULL, '请假天数判断', 'exclusiveGateway', NULL, '2025-09-30 10:28:59.243', '2025-09-30 10:28:59.244', 1, 2, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2541', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Flow_1btfy8j', NULL, NULL, '大于等于3天', 'sequenceFlow', NULL, '2025-09-30 10:28:59.245', '2025-09-30 10:28:59.245', 0, 3, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2542', 2, 'flow_udrsudec:3:2524', '2525', '2532', 'Activity_08dpyve', '2543', NULL, '董事长', 'userTask', '12', '2025-09-30 10:28:59.245', '2025-09-30 10:42:55.149', 835904, 4, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2547', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Flow_07xojag', NULL, NULL, NULL, 'sequenceFlow', NULL, '2025-09-30 10:42:55.149', '2025-09-30 10:42:55.149', 0, 1, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2548', 1, 'flow_udrsudec:3:2524', '2525', '2532', 'Activity_1437fve', '2549', NULL, '人力', 'userTask', NULL, '2025-09-30 10:42:55.150', NULL, NULL, 2, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2562', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Event_0nbd6es', NULL, NULL, '开始', 'startEvent', NULL, '2025-09-30 13:48:24.252', '2025-09-30 13:48:24.253', 1, 1, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2563', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Flow_09hvkbs', NULL, NULL, NULL, 'sequenceFlow', NULL, '2025-09-30 13:48:24.253', '2025-09-30 13:48:24.253', 0, 2, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2564', 2, 'flow_udrsudec:4:2553', '2554', '2561', 'Activity_0of3hco', '2565', NULL, '申请人', 'userTask', NULL, '2025-09-30 13:48:24.253', '2025-09-30 13:48:24.319', 66, 3, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2568', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Flow_1pq5ice', NULL, NULL, NULL, 'sequenceFlow', NULL, '2025-09-30 13:48:24.319', '2025-09-30 13:48:24.319', 0, 1, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2569', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Gateway_1dkwzin', NULL, NULL, '请假天数判断', 'exclusiveGateway', NULL, '2025-09-30 13:48:24.320', '2025-09-30 13:48:24.320', 0, 2, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2570', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Flow_1q27k5g', NULL, NULL, '小于等于3天', 'sequenceFlow', NULL, '2025-09-30 13:48:24.320', '2025-09-30 13:48:24.320', 0, 3, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('2571', 1, 'flow_udrsudec:4:2553', '2554', '2561', 'Activity_13xd1fq', '2572', NULL, '项目经理', 'userTask', '10', '2025-09-30 13:48:24.321', NULL, NULL, 4, NULL, '');

-- ----------------------------
-- Table structure for act_ru_deadletter_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_deadletter_job`;
CREATE TABLE `act_ru_deadletter_job`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `EXCLUSIVE_` tinyint(1) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ELEMENT_NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CORRELATION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DUEDATE_` timestamp(3) NULL DEFAULT NULL,
  `REPEAT_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_DEADLETTER_JOB_EXCEPTION_STACK_ID`(`EXCEPTION_STACK_ID_`) USING BTREE,
  INDEX `ACT_IDX_DEADLETTER_JOB_CUSTOM_VALUES_ID`(`CUSTOM_VALUES_ID_`) USING BTREE,
  INDEX `ACT_IDX_DEADLETTER_JOB_CORRELATION_ID`(`CORRELATION_ID_`) USING BTREE,
  INDEX `ACT_IDX_DJOB_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_DJOB_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_DJOB_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_DEADLETTER_JOB_EXECUTION`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_DEADLETTER_JOB_PROCESS_INSTANCE`(`PROCESS_INSTANCE_ID_`) USING BTREE,
  INDEX `ACT_FK_DEADLETTER_JOB_PROC_DEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_DEADLETTER_JOB_CUSTOM_VALUES` FOREIGN KEY (`CUSTOM_VALUES_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_DEADLETTER_JOB_EXCEPTION` FOREIGN KEY (`EXCEPTION_STACK_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_DEADLETTER_JOB_EXECUTION` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_DEADLETTER_JOB_PROCESS_INSTANCE` FOREIGN KEY (`PROCESS_INSTANCE_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_DEADLETTER_JOB_PROC_DEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_deadletter_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_entitylink
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_entitylink`;
CREATE TABLE `act_ru_entitylink`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `LINK_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PARENT_ELEMENT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REF_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REF_SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REF_SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ROOT_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ROOT_SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HIERARCHY_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_ENT_LNK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_ENT_LNK_REF_SCOPE`(`REF_SCOPE_ID_`, `REF_SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_ENT_LNK_ROOT_SCOPE`(`ROOT_SCOPE_ID_`, `ROOT_SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_ENT_LNK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_entitylink
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_event_subscr
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_event_subscr`;
CREATE TABLE `act_ru_event_subscr`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `EVENT_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `EVENT_NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ACTIVITY_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CONFIGURATION_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATED_` timestamp(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `LOCK_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_EVENT_SUBSCR_CONFIG_`(`CONFIGURATION_`) USING BTREE,
  INDEX `ACT_IDX_EVENT_SUBSCR_SCOPEREF_`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_EVENT_EXEC`(`EXECUTION_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_EVENT_EXEC` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_event_subscr
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_execution
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_execution`;
CREATE TABLE `act_ru_execution`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `BUSINESS_KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PARENT_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUPER_EXEC_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ROOT_PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ACT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `IS_ACTIVE_` tinyint(4) NULL DEFAULT NULL,
  `IS_CONCURRENT_` tinyint(4) NULL DEFAULT NULL,
  `IS_SCOPE_` tinyint(4) NULL DEFAULT NULL,
  `IS_EVENT_SCOPE_` tinyint(4) NULL DEFAULT NULL,
  `IS_MI_ROOT_` tinyint(4) NULL DEFAULT NULL,
  `SUSPENSION_STATE_` int(11) NULL DEFAULT NULL,
  `CACHED_ENT_STATE_` int(11) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `START_ACT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `LOCK_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `IS_COUNT_ENABLED_` tinyint(4) NULL DEFAULT NULL,
  `EVT_SUBSCR_COUNT_` int(11) NULL DEFAULT NULL,
  `TASK_COUNT_` int(11) NULL DEFAULT NULL,
  `JOB_COUNT_` int(11) NULL DEFAULT NULL,
  `TIMER_JOB_COUNT_` int(11) NULL DEFAULT NULL,
  `SUSP_JOB_COUNT_` int(11) NULL DEFAULT NULL,
  `DEADLETTER_JOB_COUNT_` int(11) NULL DEFAULT NULL,
  `EXTERNAL_WORKER_JOB_COUNT_` int(11) NULL DEFAULT NULL,
  `VAR_COUNT_` int(11) NULL DEFAULT NULL,
  `ID_LINK_COUNT_` int(11) NULL DEFAULT NULL,
  `CALLBACK_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CALLBACK_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROPAGATED_STAGE_INST_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `BUSINESS_STATUS_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_EXEC_BUSKEY`(`BUSINESS_KEY_`) USING BTREE,
  INDEX `ACT_IDC_EXEC_ROOT`(`ROOT_PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_EXEC_REF_ID_`(`REFERENCE_ID_`) USING BTREE,
  INDEX `ACT_FK_EXE_PROCINST`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_FK_EXE_PARENT`(`PARENT_ID_`) USING BTREE,
  INDEX `ACT_FK_EXE_SUPER`(`SUPER_EXEC_`) USING BTREE,
  INDEX `ACT_FK_EXE_PROCDEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_EXE_PARENT` FOREIGN KEY (`PARENT_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_EXE_PROCDEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_EXE_PROCINST` FOREIGN KEY (`PROC_INST_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ACT_FK_EXE_SUPER` FOREIGN KEY (`SUPER_EXEC_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_execution
-- ----------------------------
INSERT INTO `act_ru_execution` VALUES ('2525', 2, '2525', NULL, NULL, 'flow_udrsudec:3:2524', NULL, '2525', NULL, 1, 0, 1, 0, 0, 2, NULL, '', NULL, 'Event_0nbd6es', '2025-09-30 10:28:59.182', '3', NULL, NULL, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_execution` VALUES ('2532', 4, '2525', NULL, '2525', 'flow_udrsudec:3:2524', NULL, '2525', 'Activity_1437fve', 1, 0, 0, 0, 0, 2, NULL, '', NULL, NULL, '2025-09-30 10:28:59.182', NULL, NULL, NULL, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_execution` VALUES ('2554', 1, '2554', NULL, NULL, 'flow_udrsudec:4:2553', NULL, '2554', NULL, 1, 0, 1, 0, 0, 1, NULL, '', NULL, 'Event_0nbd6es', '2025-09-30 13:48:24.245', '3', NULL, NULL, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_execution` VALUES ('2561', 2, '2554', NULL, '2554', 'flow_udrsudec:4:2553', NULL, '2554', 'Activity_13xd1fq', 1, 0, 0, 0, 0, 1, NULL, '', NULL, NULL, '2025-09-30 13:48:24.252', NULL, NULL, NULL, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for act_ru_external_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_external_job`;
CREATE TABLE `act_ru_external_job`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `LOCK_EXP_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXCLUSIVE_` tinyint(1) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ELEMENT_NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CORRELATION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `RETRIES_` int(11) NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DUEDATE_` timestamp(3) NULL DEFAULT NULL,
  `REPEAT_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_EXTERNAL_JOB_EXCEPTION_STACK_ID`(`EXCEPTION_STACK_ID_`) USING BTREE,
  INDEX `ACT_IDX_EXTERNAL_JOB_CUSTOM_VALUES_ID`(`CUSTOM_VALUES_ID_`) USING BTREE,
  INDEX `ACT_IDX_EXTERNAL_JOB_CORRELATION_ID`(`CORRELATION_ID_`) USING BTREE,
  INDEX `ACT_IDX_EJOB_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_EJOB_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_EJOB_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  CONSTRAINT `ACT_FK_EXTERNAL_JOB_CUSTOM_VALUES` FOREIGN KEY (`CUSTOM_VALUES_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_EXTERNAL_JOB_EXCEPTION` FOREIGN KEY (`EXCEPTION_STACK_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_external_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_history_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_history_job`;
CREATE TABLE `act_ru_history_job`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `LOCK_EXP_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `RETRIES_` int(11) NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ADV_HANDLER_CFG_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_history_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_identitylink
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_identitylink`;
CREATE TABLE `act_ru_identitylink`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `GROUP_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_IDENT_LNK_USER`(`USER_ID_`) USING BTREE,
  INDEX `ACT_IDX_IDENT_LNK_GROUP`(`GROUP_ID_`) USING BTREE,
  INDEX `ACT_IDX_IDENT_LNK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_IDENT_LNK_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_IDENT_LNK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_ATHRZ_PROCEDEF`(`PROC_DEF_ID_`) USING BTREE,
  INDEX `ACT_FK_TSKASS_TASK`(`TASK_ID_`) USING BTREE,
  INDEX `ACT_FK_IDL_PROCINST`(`PROC_INST_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_ATHRZ_PROCEDEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_IDL_PROCINST` FOREIGN KEY (`PROC_INST_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TSKASS_TASK` FOREIGN KEY (`TASK_ID_`) REFERENCES `act_ru_task` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_identitylink
-- ----------------------------
INSERT INTO `act_ru_identitylink` VALUES ('2526', 1, NULL, 'starter', '3', NULL, '2525', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_identitylink` VALUES ('2538', 1, NULL, 'participant', '3', NULL, '2525', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_identitylink` VALUES ('2545', 1, NULL, 'participant', '12', NULL, '2525', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_identitylink` VALUES ('2555', 1, NULL, 'starter', '3', NULL, '2554', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_identitylink` VALUES ('2567', 1, NULL, 'participant', '3', NULL, '2554', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_identitylink` VALUES ('2574', 1, NULL, 'participant', '10', NULL, '2554', NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for act_ru_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_job`;
CREATE TABLE `act_ru_job`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `LOCK_EXP_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXCLUSIVE_` tinyint(1) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ELEMENT_NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CORRELATION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `RETRIES_` int(11) NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DUEDATE_` timestamp(3) NULL DEFAULT NULL,
  `REPEAT_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_JOB_EXCEPTION_STACK_ID`(`EXCEPTION_STACK_ID_`) USING BTREE,
  INDEX `ACT_IDX_JOB_CUSTOM_VALUES_ID`(`CUSTOM_VALUES_ID_`) USING BTREE,
  INDEX `ACT_IDX_JOB_CORRELATION_ID`(`CORRELATION_ID_`) USING BTREE,
  INDEX `ACT_IDX_JOB_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_JOB_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_JOB_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_JOB_EXECUTION`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_JOB_PROCESS_INSTANCE`(`PROCESS_INSTANCE_ID_`) USING BTREE,
  INDEX `ACT_FK_JOB_PROC_DEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_JOB_CUSTOM_VALUES` FOREIGN KEY (`CUSTOM_VALUES_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_JOB_EXCEPTION` FOREIGN KEY (`EXCEPTION_STACK_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_JOB_EXECUTION` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_JOB_PROCESS_INSTANCE` FOREIGN KEY (`PROCESS_INSTANCE_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_JOB_PROC_DEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_suspended_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_suspended_job`;
CREATE TABLE `act_ru_suspended_job`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `EXCLUSIVE_` tinyint(1) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ELEMENT_NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CORRELATION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `RETRIES_` int(11) NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DUEDATE_` timestamp(3) NULL DEFAULT NULL,
  `REPEAT_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_SUSPENDED_JOB_EXCEPTION_STACK_ID`(`EXCEPTION_STACK_ID_`) USING BTREE,
  INDEX `ACT_IDX_SUSPENDED_JOB_CUSTOM_VALUES_ID`(`CUSTOM_VALUES_ID_`) USING BTREE,
  INDEX `ACT_IDX_SUSPENDED_JOB_CORRELATION_ID`(`CORRELATION_ID_`) USING BTREE,
  INDEX `ACT_IDX_SJOB_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_SJOB_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_SJOB_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_SUSPENDED_JOB_EXECUTION`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_SUSPENDED_JOB_PROCESS_INSTANCE`(`PROCESS_INSTANCE_ID_`) USING BTREE,
  INDEX `ACT_FK_SUSPENDED_JOB_PROC_DEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_SUSPENDED_JOB_CUSTOM_VALUES` FOREIGN KEY (`CUSTOM_VALUES_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SUSPENDED_JOB_EXCEPTION` FOREIGN KEY (`EXCEPTION_STACK_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SUSPENDED_JOB_EXECUTION` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SUSPENDED_JOB_PROCESS_INSTANCE` FOREIGN KEY (`PROCESS_INSTANCE_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SUSPENDED_JOB_PROC_DEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_suspended_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_task
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_task`;
CREATE TABLE `act_ru_task`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROPAGATED_STAGE_INST_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PARENT_TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_DEF_KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `OWNER_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ASSIGNEE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DELEGATION_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PRIORITY_` int(11) NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `DUE_DATE_` datetime(3) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUSPENSION_STATE_` int(11) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  `FORM_KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CLAIM_TIME_` datetime(3) NULL DEFAULT NULL,
  `IS_COUNT_ENABLED_` tinyint(4) NULL DEFAULT NULL,
  `VAR_COUNT_` int(11) NULL DEFAULT NULL,
  `ID_LINK_COUNT_` int(11) NULL DEFAULT NULL,
  `SUB_TASK_COUNT_` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_TASK_CREATE`(`CREATE_TIME_`) USING BTREE,
  INDEX `ACT_IDX_TASK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_TASK_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_TASK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_TASK_EXE`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_TASK_PROCINST`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_FK_TASK_PROCDEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_TASK_EXE` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TASK_PROCDEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TASK_PROCINST` FOREIGN KEY (`PROC_INST_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_task
-- ----------------------------
INSERT INTO `act_ru_task` VALUES ('2549', 2, '2532', '2525', 'flow_udrsudec:3:2524', NULL, NULL, NULL, NULL, NULL, NULL, '人力', NULL, NULL, 'Activity_1437fve', NULL, NULL, NULL, 50, '2025-09-30 10:42:55.150', NULL, NULL, 2, '', NULL, NULL, 1, 0, 0, 0);
INSERT INTO `act_ru_task` VALUES ('2572', 1, '2561', '2554', 'flow_udrsudec:4:2553', NULL, NULL, NULL, NULL, NULL, NULL, '项目经理', NULL, NULL, 'Activity_13xd1fq', NULL, '10', NULL, 50, '2025-09-30 13:48:24.321', NULL, NULL, 1, '', NULL, NULL, 1, 0, 0, 0);

-- ----------------------------
-- Table structure for act_ru_timer_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_timer_job`;
CREATE TABLE `act_ru_timer_job`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `LOCK_EXP_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXCLUSIVE_` tinyint(1) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `ELEMENT_NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CORRELATION_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `RETRIES_` int(11) NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DUEDATE_` timestamp(3) NULL DEFAULT NULL,
  `REPEAT_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_TIMER_JOB_EXCEPTION_STACK_ID`(`EXCEPTION_STACK_ID_`) USING BTREE,
  INDEX `ACT_IDX_TIMER_JOB_CUSTOM_VALUES_ID`(`CUSTOM_VALUES_ID_`) USING BTREE,
  INDEX `ACT_IDX_TIMER_JOB_CORRELATION_ID`(`CORRELATION_ID_`) USING BTREE,
  INDEX `ACT_IDX_TIMER_JOB_DUEDATE`(`DUEDATE_`) USING BTREE,
  INDEX `ACT_IDX_TJOB_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_TJOB_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_TJOB_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_TIMER_JOB_EXECUTION`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_TIMER_JOB_PROCESS_INSTANCE`(`PROCESS_INSTANCE_ID_`) USING BTREE,
  INDEX `ACT_FK_TIMER_JOB_PROC_DEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_TIMER_JOB_CUSTOM_VALUES` FOREIGN KEY (`CUSTOM_VALUES_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TIMER_JOB_EXCEPTION` FOREIGN KEY (`EXCEPTION_STACK_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TIMER_JOB_EXECUTION` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TIMER_JOB_PROCESS_INSTANCE` FOREIGN KEY (`PROCESS_INSTANCE_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TIMER_JOB_PROC_DEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_timer_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_variable
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_variable`;
CREATE TABLE `act_ru_variable`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `BYTEARRAY_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `DOUBLE_` double NULL DEFAULT NULL,
  `LONG_` bigint(20) NULL DEFAULT NULL,
  `TEXT_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TEXT2_` varchar(4000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_VAR_SCOPE_ID_TYPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_RU_VAR_SUB_ID_TYPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_VAR_BYTEARRAY`(`BYTEARRAY_ID_`) USING BTREE,
  INDEX `ACT_IDX_VARIABLE_TASK_ID`(`TASK_ID_`) USING BTREE,
  INDEX `ACT_FK_VAR_EXE`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_VAR_PROCINST`(`PROC_INST_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_VAR_BYTEARRAY` FOREIGN KEY (`BYTEARRAY_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_VAR_EXE` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_VAR_PROCINST` FOREIGN KEY (`PROC_INST_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_variable
-- ----------------------------
INSERT INTO `act_ru_variable` VALUES ('2528', 1, 'serializable', 'formJson', '2525', '2525', NULL, NULL, NULL, NULL, '2527', NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_variable` VALUES ('2530', 1, 'string', 'vacation_day', '2525', '2525', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '8', NULL);
INSERT INTO `act_ru_variable` VALUES ('2531', 1, 'long', 'INITIATOR', '2525', '2525', NULL, NULL, NULL, NULL, NULL, NULL, 3, '3', NULL);
INSERT INTO `act_ru_variable` VALUES ('2557', 1, 'serializable', 'formJson', '2554', '2554', NULL, NULL, NULL, NULL, '2556', NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_variable` VALUES ('2559', 1, 'string', 'vacation_day', '2554', '2554', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL);
INSERT INTO `act_ru_variable` VALUES ('2560', 1, 'long', 'INITIATOR', '2554', '2554', NULL, NULL, NULL, NULL, NULL, NULL, 3, '3', NULL);

-- ----------------------------
-- Table structure for flw_channel_definition
-- ----------------------------
DROP TABLE IF EXISTS `flw_channel_definition`;
CREATE TABLE `flw_channel_definition`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `VERSION_` int(11) NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `IMPLEMENTATION_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_CHANNEL_DEF_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_channel_definition
-- ----------------------------

-- ----------------------------
-- Table structure for flw_ev_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `flw_ev_databasechangelog`;
CREATE TABLE `flw_ev_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `DATEEXECUTED` datetime NOT NULL,
  `ORDEREXECUTED` int(11) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_ev_databasechangelog
-- ----------------------------
INSERT INTO `flw_ev_databasechangelog` VALUES ('1', 'flowable', 'org/flowable/eventregistry/db/liquibase/flowable-eventregistry-db-changelog.xml', '2025-09-26 11:33:04', 1, 'EXECUTED', '8:1b0c48c9cf7945be799d868a2626d687', 'createTable tableName=FLW_EVENT_DEPLOYMENT; createTable tableName=FLW_EVENT_RESOURCE; createTable tableName=FLW_EVENT_DEFINITION; createIndex indexName=ACT_IDX_EVENT_DEF_UNIQ, tableName=FLW_EVENT_DEFINITION; createTable tableName=FLW_CHANNEL_DEFIN...', '', NULL, '4.3.5', NULL, NULL, '8886148456');
INSERT INTO `flw_ev_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/eventregistry/db/liquibase/flowable-eventregistry-db-changelog.xml', '2025-09-26 11:33:04', 2, 'EXECUTED', '8:0ea825feb8e470558f0b5754352b9cda', 'addColumn tableName=FLW_CHANNEL_DEFINITION; addColumn tableName=FLW_CHANNEL_DEFINITION', '', NULL, '4.3.5', NULL, NULL, '8886148456');
INSERT INTO `flw_ev_databasechangelog` VALUES ('3', 'flowable', 'org/flowable/eventregistry/db/liquibase/flowable-eventregistry-db-changelog.xml', '2025-09-26 11:33:04', 3, 'EXECUTED', '8:3c2bb293350b5cbe6504331980c9dcee', 'customChange', '', NULL, '4.3.5', NULL, NULL, '8886148456');

-- ----------------------------
-- Table structure for flw_ev_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `flw_ev_databasechangeloglock`;
CREATE TABLE `flw_ev_databasechangeloglock`  (
  `ID` int(11) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_ev_databasechangeloglock
-- ----------------------------
INSERT INTO `flw_ev_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for flw_event_definition
-- ----------------------------
DROP TABLE IF EXISTS `flw_event_definition`;
CREATE TABLE `flw_event_definition`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `VERSION_` int(11) NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_EVENT_DEF_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_event_definition
-- ----------------------------

-- ----------------------------
-- Table structure for flw_event_deployment
-- ----------------------------
DROP TABLE IF EXISTS `flw_event_deployment`;
CREATE TABLE `flw_event_deployment`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_event_deployment
-- ----------------------------

-- ----------------------------
-- Table structure for flw_event_resource
-- ----------------------------
DROP TABLE IF EXISTS `flw_event_resource`;
CREATE TABLE `flw_event_resource`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RESOURCE_BYTES_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_event_resource
-- ----------------------------

-- ----------------------------
-- Table structure for flw_ru_batch
-- ----------------------------
DROP TABLE IF EXISTS `flw_ru_batch`;
CREATE TABLE `flw_ru_batch`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `TYPE_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `SEARCH_KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SEARCH_KEY2_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NOT NULL,
  `COMPLETE_TIME_` datetime(3) NULL DEFAULT NULL,
  `STATUS_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `BATCH_DOC_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_ru_batch
-- ----------------------------

-- ----------------------------
-- Table structure for flw_ru_batch_part
-- ----------------------------
DROP TABLE IF EXISTS `flw_ru_batch_part`;
CREATE TABLE `flw_ru_batch_part`  (
  `ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `REV_` int(11) NULL DEFAULT NULL,
  `BATCH_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TYPE_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `SCOPE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SEARCH_KEY_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `SEARCH_KEY2_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NOT NULL,
  `COMPLETE_TIME_` datetime(3) NULL DEFAULT NULL,
  `STATUS_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `RESULT_DOC_ID_` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `FLW_IDX_BATCH_PART`(`BATCH_ID_`) USING BTREE,
  CONSTRAINT `FLW_FK_BATCH_PART_PARENT` FOREIGN KEY (`BATCH_ID_`) REFERENCES `flw_ru_batch` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_ru_batch_part
-- ----------------------------

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table
-- ----------------------------

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint(20) NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '日历信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint(13) NOT NULL COMMENT '触发的时间',
  `sched_time` bigint(13) NOT NULL COMMENT '定时器制定的时间',
  `priority` int(11) NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '已触发的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '任务详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '暂停的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint(13) NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint(13) NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '调度器状态表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint(7) NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint(12) NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint(10) NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int(11) NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int(11) NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint(20) NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint(20) NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint(13) NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint(13) NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int(11) NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint(13) NOT NULL COMMENT '开始时间',
  `end_time` bigint(13) NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint(2) NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name`, `job_name`, `job_group`) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '触发器详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int(5) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2025-09-26 11:31:51', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-09-26 11:31:51', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2025-09-26 11:31:51', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2025-09-26 11:31:51', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2025-09-26 11:31:51', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2025-09-26 11:31:51', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');

-- ----------------------------
-- Table structure for sys_deploy_form
-- ----------------------------
DROP TABLE IF EXISTS `sys_deploy_form`;
CREATE TABLE `sys_deploy_form`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `form_id` bigint(20) NULL DEFAULT NULL COMMENT '表单主键',
  `deploy_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '流程实例主键',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '流程实例关联表单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_deploy_form
-- ----------------------------
INSERT INTO `sys_deploy_form` VALUES (1, 1, '20');
INSERT INTO `sys_deploy_form` VALUES (2, 1, '2517');
INSERT INTO `sys_deploy_form` VALUES (3, 1, '2521');
INSERT INTO `sys_deploy_form` VALUES (4, 1, '2550');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int(4) NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 110 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int(4) NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 111 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (100, 0, '系统指定', 'fixed', 'exp_data_type', NULL, 'default', 'N', '0', 'admin', '2024-03-12 09:04:46', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (101, 0, '动态选择', 'dynamic', 'exp_data_type', NULL, 'default', 'N', '0', 'admin', '2024-03-12 09:05:02', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (104, 0, '任务监听', '1', 'sys_listener_type', NULL, 'default', 'N', '0', 'admin', '2022-12-25 11:47:26', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (105, 2, '执行监听', '2', 'sys_listener_type', NULL, 'default', 'N', '0', 'admin', '2022-12-25 11:47:37', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (106, 0, 'JAVA类', 'classListener', 'sys_listener_value_type', NULL, 'default', 'N', '0', 'admin', '2022-12-25 11:48:55', 'admin', '2024-09-05 21:38:02', NULL);
INSERT INTO `sys_dict_data` VALUES (107, 0, '表达式', 'expressionListener', 'sys_listener_value_type', NULL, 'default', 'N', '0', 'admin', '2022-12-25 11:49:05', 'admin', '2024-09-05 21:38:10', NULL);
INSERT INTO `sys_dict_data` VALUES (108, 0, '代理表达式', 'delegateExpressionListener', 'sys_listener_value_type', NULL, 'default', 'N', '0', 'admin', '2022-12-25 11:49:16', 'admin', '2024-09-05 21:38:16', NULL);
INSERT INTO `sys_dict_data` VALUES (109, 0, '请假', 'leave', 'sys_process_category', NULL, 'default', 'N', '0', 'admin', '2024-03-12 09:08:42', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (110, 0, '报销', 'expense', 'sys_process_category', NULL, 'default', 'N', '0', 'admin', '2024-03-12 09:09:02', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 106 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (100, '表达式类型', 'exp_data_type', '0', 'admin', '2024-03-12 09:03:02', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (102, '监听类型', 'sys_listener_type', '0', 'admin', '2022-12-18 22:03:07', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (103, '监听值类型', 'sys_listener_value_type', '0', 'admin', '2022-12-18 22:03:39', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (104, '监听属性', 'sys_listener_event_type', '0', 'admin', '2022-12-18 22:04:29', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (105, '流程分类', 'sys_process_category', '0', 'admin', '2024-03-12 09:08:18', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_expression
-- ----------------------------
DROP TABLE IF EXISTS `sys_expression`;
CREATE TABLE `sys_expression`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '表单主键',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表达式名称',
  `expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表达式内容',
  `data_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表达式类型',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人员',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人员',
  `status` tinyint(2) NULL DEFAULT 0 COMMENT '状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '流程表达式' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_expression
-- ----------------------------

-- ----------------------------
-- Table structure for sys_form
-- ----------------------------
DROP TABLE IF EXISTS `sys_form`;
CREATE TABLE `sys_form`  (
  `form_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '表单主键',
  `form_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表单名称',
  `form_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '表单内容',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人员',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人员',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`form_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '流程表单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_form
-- ----------------------------
INSERT INTO `sys_form` VALUES (1, '请假表单', '{\"widgetList\":[{\"type\":\"input\",\"icon\":\"text-field\",\"formItemFlag\":true,\"options\":{\"name\":\"vacation_day\",\"label\":\"请假天数\",\"labelAlign\":\"\",\"type\":\"text\",\"defaultValue\":\"\",\"placeholder\":\"\",\"columnWidth\":\"200px\",\"size\":\"\",\"labelWidth\":null,\"labelHidden\":false,\"readonly\":false,\"disabled\":false,\"hidden\":false,\"clearable\":true,\"showPassword\":false,\"required\":false,\"requiredHint\":\"\",\"validation\":\"\",\"validationHint\":\"\",\"customClass\":[],\"labelIconClass\":null,\"labelIconPosition\":\"rear\",\"labelTooltip\":null,\"minLength\":null,\"maxLength\":null,\"showWordLimit\":false,\"prefixIcon\":\"\",\"suffixIcon\":\"\",\"appendButton\":false,\"appendButtonDisabled\":false,\"buttonIcon\":\"el-icon-search\",\"onCreated\":\"\",\"onMounted\":\"\",\"onInput\":\"\",\"onChange\":\"\",\"onFocus\":\"\",\"onBlur\":\"\",\"onValidate\":\"\",\"onAppendButtonClick\":\"\",\"prependText\":\"\",\"appendText\":\"\"},\"id\":\"input84705\"}],\"formConfig\":{\"modelName\":\"formData\",\"refName\":\"vForm\",\"rulesName\":\"rules\",\"labelWidth\":80,\"labelPosition\":\"left\",\"size\":\"\",\"labelAlign\":\"label-left-align\",\"cssCode\":\"\",\"customClass\":\"\",\"functions\":\"\",\"layoutType\":\"PC\",\"onFormCreated\":\"\",\"onFormMounted\":\"\",\"onFormDataChange\":\"\",\"onFormValidate\":\"\"}}', '2025-09-30 17:53:51', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2025-09-26 11:31:51', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_listener
-- ----------------------------
DROP TABLE IF EXISTS `sys_listener`;
CREATE TABLE `sys_listener`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '表单主键',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `type` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '监听类型',
  `event_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '事件类型',
  `value_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '值类型',
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '执行内容',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人员',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人员',
  `status` tinyint(2) NULL DEFAULT 0 COMMENT '状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '流程监听' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_listener
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status`) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 131 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-26 11:34:56');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '172.31.0.215', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-26 15:17:53');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '172.31.0.215', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-26 15:51:35');
INSERT INTO `sys_logininfor` VALUES (103, 'tony', '172.31.0.215', '内网IP', 'Chrome 14', 'Windows 10', '1', '用户不存在/密码错误', '2025-09-26 16:22:35');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '172.31.0.215', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-09-26 16:22:41');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '172.31.0.215', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-26 16:22:46');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '172.31.0.215', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-28 09:13:55');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '172.31.0.215', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-28 16:11:31');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '172.31.0.215', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-28 16:12:02');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '172.31.0.215', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-28 16:33:48');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '172.31.0.215', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-28 17:15:37');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-30 09:04:16');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-09-30 09:54:27');
INSERT INTO `sys_logininfor` VALUES (113, 'weinayu', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-30 09:54:42');
INSERT INTO `sys_logininfor` VALUES (114, 'weinayu', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-09-30 09:56:15');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-30 09:56:20');
INSERT INTO `sys_logininfor` VALUES (116, 'weinayu', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '登录成功', '2025-09-30 10:04:38');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '172.31.0.215', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-30 10:07:57');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-30 10:24:53');
INSERT INTO `sys_logininfor` VALUES (119, 'weinayu', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '登录成功', '2025-09-30 10:25:38');
INSERT INTO `sys_logininfor` VALUES (120, 'weinayu', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '退出成功', '2025-09-30 10:29:45');
INSERT INTO `sys_logininfor` VALUES (121, 'guhanpeng', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '登录成功', '2025-09-30 10:29:57');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '登录成功', '2025-09-30 12:42:15');
INSERT INTO `sys_logininfor` VALUES (123, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-30 12:56:02');
INSERT INTO `sys_logininfor` VALUES (124, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-09-30 13:46:01');
INSERT INTO `sys_logininfor` VALUES (125, 'weinayu', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '登录成功', '2025-09-30 13:48:09');
INSERT INTO `sys_logininfor` VALUES (126, 'weinayu', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '登录成功', '2025-09-30 14:52:49');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-10 10:01:54');
INSERT INTO `sys_logininfor` VALUES (128, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-10 13:24:22');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-13 15:33:23');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-04-16 20:35:45');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int(4) NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int(1) NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int(1) NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2048 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2025-09-26 11:31:51', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2025-09-26 11:31:51', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2025-09-26 11:31:51', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (4, '若依官网', 0, 4, 'http://ruoyi.vip', NULL, '', '', 0, 0, 'M', '1', '0', '', 'guide', 'admin', '2025-09-26 11:31:51', 'admin', '2025-09-26 15:18:16', '若依官网地址');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2025-09-26 11:31:51', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2025-09-26 11:31:51', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2025-09-26 11:31:51', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2025-09-26 11:31:51', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2025-09-26 11:31:51', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2025-09-26 11:31:51', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2025-09-26 11:31:51', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2025-09-26 11:31:51', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2025-09-26 11:31:51', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2025-09-26 11:31:51', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2025-09-26 11:31:51', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2025-09-26 11:31:51', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2025-09-26 11:31:51', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2025-09-26 11:31:51', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2025-09-26 11:31:51', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2025-09-26 11:31:51', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2025-09-26 11:31:51', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2025-09-26 11:31:51', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2025-09-26 11:31:51', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2025-09-26 11:31:51', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2020, '流程管理', 0, 6, 'flowable', NULL, NULL, NULL, 1, 0, 'M', '0', '0', '', 'cascader', 'tony', '2021-03-25 11:35:09', 'admin', '2022-12-29 17:39:22', '');
INSERT INTO `sys_menu` VALUES (2022, '流程定义', 2020, 2, 'definition', 'flowable/definition/index', NULL, NULL, 1, 0, 'C', '0', '0', '', 'job', 'tony', '2021-03-25 13:53:55', 'admin', '2022-12-29 17:40:39', '');
INSERT INTO `sys_menu` VALUES (2023, '任务管理', 0, 7, 'task', NULL, NULL, NULL, 1, 0, 'M', '0', '0', '', 'dict', 'tony', '2021-03-26 10:53:10', 'admin', '2021-03-29 09:37:40', '');
INSERT INTO `sys_menu` VALUES (2024, '待办任务', 2023, 2, 'todo', 'flowable/task/todo/index', NULL, NULL, 1, 1, 'C', '0', '0', '', 'cascader', 'admin', '2021-03-26 10:55:52', 'admin', '2021-03-30 09:26:36', '');
INSERT INTO `sys_menu` VALUES (2025, '已办任务', 2023, 3, 'finished', 'flowable/task/finished/index', NULL, NULL, 1, 1, 'C', '0', '0', '', 'time-range', 'admin', '2021-03-26 10:57:54', 'admin', '2021-03-30 09:26:50', '');
INSERT INTO `sys_menu` VALUES (2026, '已发任务', 2023, 1, 'process', 'flowable/task/myProcess/index', NULL, NULL, 1, 1, 'C', '0', '0', '', 'guide', 'admin', '2021-03-30 09:26:23', 'admin', '2022-12-12 09:58:07', '');
INSERT INTO `sys_menu` VALUES (2027, '表单配置', 2020, 2, 'form', 'flowable/task/form/index', NULL, NULL, 1, 1, 'C', '0', '0', 'flowable:form:list', 'form', 'admin', '2021-03-30 22:55:12', 'admin', '2023-08-19 15:54:57', '');
INSERT INTO `sys_menu` VALUES (2028, '新增', 2027, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'flowable:form:add', '#', 'admin', '2021-07-07 14:23:37', 'admin', '2023-08-16 09:17:38', '');
INSERT INTO `sys_menu` VALUES (2029, '删除', 2027, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'flowable:form:remove', '#', 'admin', '2021-07-07 14:24:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2030, '编辑', 2027, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'flowable:form:edit', '#', 'admin', '2021-07-07 14:24:31', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2031, '新增', 2026, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'system:deployment:add', '#', 'admin', '2021-07-07 14:25:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2032, '编辑', 2026, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'system:deployment:edit', '#', 'admin', '2021-07-07 14:25:47', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2033, '删除', 2026, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'system:deployment:remove', '#', 'admin', '2021-07-07 14:26:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2034, '查询', 2027, 4, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'flowable:form:query', '#', 'admin', '2021-07-08 14:05:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2035, '修改密码', 100, 8, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'system:user:updatePwd', '#', 'admin', '2022-04-29 11:27:13', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2036, '流程表达式', 2020, 3, 'expression', 'flowable/expression/index', NULL, NULL, 1, 1, 'C', '0', '0', 'system:expression:list', 'list', 'admin', '2022-12-12 17:12:19', 'admin', '2022-12-12 17:13:44', '流程达式菜单');
INSERT INTO `sys_menu` VALUES (2037, '流程达式查询', 2036, 1, '#', '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:expression:query', '#', 'admin', '2022-12-12 17:12:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2038, '流程达式新增', 2036, 2, '#', '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:expression:add', '#', 'admin', '2022-12-12 17:12:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2039, '流程达式修改', 2036, 3, '#', '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:expression:edit', '#', 'admin', '2022-12-12 17:12:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2040, '流程达式删除', 2036, 4, '#', '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:expression:remove', '#', 'admin', '2022-12-12 17:12:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2041, '流程达式导出', 2036, 5, '#', '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:expression:export', '#', 'admin', '2022-12-12 17:12:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2042, '流程监听', 2020, 4, 'listener', 'flowable/listener/index', NULL, NULL, 1, 0, 'C', '0', '0', 'system:listener:list', 'monitor', 'admin', '2022-12-25 11:44:16', 'admin', '2022-12-29 08:59:21', '流程监听菜单');
INSERT INTO `sys_menu` VALUES (2043, '流程监听查询', 2042, 1, '#', '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:listener:query', '#', 'admin', '2022-12-25 11:44:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2044, '流程监听新增', 2042, 2, '#', '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:listener:add', '#', 'admin', '2022-12-25 11:44:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2045, '流程监听修改', 2042, 3, '#', '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:listener:edit', '#', 'admin', '2022-12-25 11:44:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2046, '流程监听删除', 2042, 4, '#', '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:listener:remove', '#', 'admin', '2022-12-25 11:44:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2047, '流程监听导出', 2042, 5, '#', '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:listener:export', '#', 'admin', '2022-12-25 11:44:16', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int(4) NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2025-09-26 11:31:51', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2025-09-26 11:31:51', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int(2) NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int(1) NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int(1) NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint(20) NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type`) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status`) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 146 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'admin', '研发部门', '/flowable/definition/save', '127.0.0.1', '内网IP', '{\"name\":\"flow_vtyoay7u\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:bioc=\\\"http://bpmn.io/schema/bpmn/biocolor/1.0\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_ihm2dflu\\\" name=\\\"flow_vtyoay7u\\\">\\n    <startEvent id=\\\"start_event\\\" name=\\\"开始\\\" />\\n  </process>\\n  <bpmndi:BPMNDiagram id=\\\"BPMNDiagram_flow\\\">\\n    <bpmndi:BPMNPlane id=\\\"BPMNPlane_flow\\\" bpmnElement=\\\"flow_ihm2dflu\\\">\\n      <bpmndi:BPMNShape id=\\\"BPMNShape_start_event\\\" bpmnElement=\\\"start_event\\\" bioc:stroke=\\\"\\\">\\n        <omgdc:Bounds x=\\\"240\\\" y=\\\"200\\\" width=\\\"30\\\" height=\\\"30\\\" />\\n        <bpmndi:BPMNLabel>\\n          <omgdc:Bounds x=\\\"242\\\" y=\\\"237\\\" width=\\\"23\\\" height=\\\"14\\\" />\\n        </bpmndi:BPMNLabel>\\n      </bpmndi:BPMNShape>\\n    </bpmndi:BPMNPlane>\\n  </bpmndi:BPMNDiagram>\\n</definitions>\\n\"}', '{\"msg\":\"导入成功\",\"code\":200}', 0, NULL, '2025-09-26 11:36:03', 362);
INSERT INTO `sys_oper_log` VALUES (101, '删除流程', 3, 'com.ruoyi.flowable.controller.FlowDefinitionController.delete()', 'DELETE', 1, 'admin', '研发部门', '/flowable/definition/1', '127.0.0.1', '内网IP', '[\"1\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-26 11:36:07', 39);
INSERT INTO `sys_oper_log` VALUES (102, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '172.31.0.215', '内网IP', '{\"children\":[],\"createTime\":\"2025-09-26 11:31:51\",\"icon\":\"guide\",\"isCache\":\"0\",\"isFrame\":\"0\",\"menuId\":4,\"menuName\":\"若依官网\",\"menuType\":\"M\",\"orderNum\":4,\"params\":{},\"parentId\":0,\"path\":\"http://ruoyi.vip\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-26 15:18:16', 20);
INSERT INTO `sys_oper_log` VALUES (103, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'admin', '研发部门', '/flowable/definition/save', '172.31.0.215', '内网IP', '{\"name\":\"flow_pg7cy9c9\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:bioc=\\\"http://bpmn.io/schema/bpmn/biocolor/1.0\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_bd65er9i\\\" name=\\\"flow_pg7cy9c9\\\">\\n    <startEvent id=\\\"start_event\\\" name=\\\"开始\\\" />\\n  </process>\\n  <bpmndi:BPMNDiagram id=\\\"BPMNDiagram_flow\\\">\\n    <bpmndi:BPMNPlane id=\\\"BPMNPlane_flow\\\" bpmnElement=\\\"flow_bd65er9i\\\">\\n      <bpmndi:BPMNShape id=\\\"BPMNShape_start_event\\\" bpmnElement=\\\"start_event\\\" bioc:stroke=\\\"\\\">\\n        <omgdc:Bounds x=\\\"240\\\" y=\\\"200\\\" width=\\\"30\\\" height=\\\"30\\\" />\\n        <bpmndi:BPMNLabel>\\n          <omgdc:Bounds x=\\\"242\\\" y=\\\"237\\\" width=\\\"23\\\" height=\\\"14\\\" />\\n        </bpmndi:BPMNLabel>\\n      </bpmndi:BPMNShape>\\n    </bpmndi:BPMNPlane>\\n  </bpmndi:BPMNDiagram>\\n</definitions>\\n\"}', '{\"msg\":\"\\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Table \'ry-flow.ACT_RE_PROCDEF\' doesn\'t exist\\n### The error may exist in org/flowable/db/mapping/entity/ProcessDefinition.xml\\n### The error may involve org.flowable.engine.impl.persistence.entity.ProcessDefinitionEntityImpl.selectLatestProcessDefinitionByKey-Inline\\n### The error occurred while setting parameters\\n### SQL: select *     from ACT_RE_PROCDEF      where KEY_ = ? and           (TENANT_ID_ = \'\'  or TENANT_ID_ is null) and           DERIVED_FROM_ is null and           VERSION_ = (select max(VERSION_) from ACT_RE_PROCDEF where KEY_ = ? and (TENANT_ID_ = \'\' or TENANT_ID_ is null))\\n### Cause: java.sql.SQLSyntaxErrorException: Table \'ry-flow.ACT_RE_PROCDEF\' doesn\'t exist\",\"code\":500}', 0, NULL, '2025-09-28 16:12:47', 78);
INSERT INTO `sys_oper_log` VALUES (104, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'admin', '研发部门', '/flowable/definition/save', '172.31.0.215', '内网IP', '{\"name\":\"flow_fbyxqs8c\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:di=\\\"http://www.omg.org/spec/DD/20100524/DI\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_o7glw3ok\\\" name=\\\"flow_fbyxqs8c\\\">\\n    <startEvent id=\\\"Event_04au1jk\\\">\\n      <outgoing>Flow_16odnyc</outgoing>\\n    </startEvent>\\n    <userTask id=\\\"Activity_1iirv7e\\\">\\n      <incoming>Flow_16odnyc</incoming>\\n      <outgoing>Flow_0vxqfz0</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_16odnyc\\\" sourceRef=\\\"Event_04au1jk\\\" targetRef=\\\"Activity_1iirv7e\\\" />\\n    <userTask id=\\\"Activity_1mrl1lu\\\">\\n      <incoming>Flow_0vxqfz0</incoming>\\n      <outgoing>Flow_0o82q6b</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_0vxqfz0\\\" sourceRef=\\\"Activity_1iirv7e\\\" targetRef=\\\"Activity_1mrl1lu\\\" />\\n    <userTask id=\\\"Activity_1fgmeup\\\">\\n      <incoming>Flow_0o82q6b</incoming>\\n      <outgoing>Flow_1ikbt80</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_0o82q6b\\\" sourceRef=\\\"Activity_1mrl1lu\\\" targetRef=\\\"Activity_1fgmeup\\\" />\\n    <exclusiveGateway id=\\\"Gateway_1bxpbyt\\\">\\n      <incoming>Flow_1ikbt80</incoming>\\n      <outgoing>Flow_0dp1yz2</outgoing>\\n    </exclusiveGateway>\\n    <sequenceFlow id=\\\"Flow_1ikbt80\\\" sourceRef=\\\"Activity_1fgmeup\\\" targetRef=\\\"Gateway_1bxpbyt\\\" />\\n    <endEvent id=\\\"Event_0ec6cpb\\\">\\n      <incoming>Flow_0dp1yz2</incoming>\\n    </endEvent>\\n    <sequenceFlow id=\\\"Flow_0dp1yz2\\\" sourceRef=\\\"Gateway_1bxpbyt\\\" targetRef=\\\"Event_0ec6cpb\\\" />\\n  </process>\\n  <bpmndi:BPMNDiagram id=\\\"BPMNDiagram_flow\\\">\\n    <bpmndi:BPMNPlane id=\\\"BPMNPlane_flow\\\" bpmnElement=\\\"flow_o7glw3ok\\\">\\n      <bpmndi:BPMNShape id=\\\"Event_04au1jk_di\\\" bpmnElement=\\', '{\"msg\":\"导入成功\",\"code\":200}', 0, NULL, '2025-09-28 16:17:19', 137);
INSERT INTO `sys_oper_log` VALUES (105, '删除流程', 3, 'com.ruoyi.flowable.controller.FlowDefinitionController.delete()', 'DELETE', 1, 'admin', '研发部门', '/flowable/definition/8', '172.31.0.215', '内网IP', '[\"8\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-28 16:17:22', 29);
INSERT INTO `sys_oper_log` VALUES (106, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'admin', '研发部门', '/flowable/definition/save', '172.31.0.215', '内网IP', '{\"name\":\"flow_oa3ptu2h\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:bioc=\\\"http://bpmn.io/schema/bpmn/biocolor/1.0\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_74rwcx3x\\\" name=\\\"flow_oa3ptu2h\\\">\\n    <startEvent id=\\\"start_event\\\" name=\\\"开始\\\" />\\n  </process>\\n  <bpmndi:BPMNDiagram id=\\\"BPMNDiagram_flow\\\">\\n    <bpmndi:BPMNPlane id=\\\"BPMNPlane_flow\\\" bpmnElement=\\\"flow_74rwcx3x\\\">\\n      <bpmndi:BPMNShape id=\\\"BPMNShape_start_event\\\" bpmnElement=\\\"start_event\\\" bioc:stroke=\\\"\\\">\\n        <omgdc:Bounds x=\\\"240\\\" y=\\\"200\\\" width=\\\"30\\\" height=\\\"30\\\" />\\n        <bpmndi:BPMNLabel>\\n          <omgdc:Bounds x=\\\"242\\\" y=\\\"237\\\" width=\\\"23\\\" height=\\\"14\\\" />\\n        </bpmndi:BPMNLabel>\\n      </bpmndi:BPMNShape>\\n    </bpmndi:BPMNPlane>\\n  </bpmndi:BPMNDiagram>\\n</definitions>\\n\"}', '{\"msg\":\"导入成功\",\"code\":200}', 0, NULL, '2025-09-28 16:44:54', 67);
INSERT INTO `sys_oper_log` VALUES (107, '删除流程', 3, 'com.ruoyi.flowable.controller.FlowDefinitionController.delete()', 'DELETE', 1, 'admin', '研发部门', '/flowable/definition/12', '172.31.0.215', '内网IP', '[\"12\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-28 16:44:57', 24);
INSERT INTO `sys_oper_log` VALUES (108, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'admin', '研发部门', '/flowable/definition/save', '172.31.0.215', '内网IP', '{\"name\":\"flow_7h3gf6ws\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:di=\\\"http://www.omg.org/spec/DD/20100524/DI\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_iwl19a3e\\\" name=\\\"flow_7h3gf6ws\\\">\\n    <startEvent id=\\\"Event_0cm2h47\\\">\\n      <outgoing>Flow_1u94868</outgoing>\\n    </startEvent>\\n    <userTask id=\\\"Activity_1xpzp9z\\\">\\n      <incoming>Flow_1u94868</incoming>\\n      <outgoing>Flow_1nprwqz</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1u94868\\\" sourceRef=\\\"Event_0cm2h47\\\" targetRef=\\\"Activity_1xpzp9z\\\" />\\n    <userTask id=\\\"Activity_1csocl1\\\">\\n      <incoming>Flow_1nprwqz</incoming>\\n      <outgoing>Flow_1jclsqm</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1nprwqz\\\" sourceRef=\\\"Activity_1xpzp9z\\\" targetRef=\\\"Activity_1csocl1\\\" />\\n    <userTask id=\\\"Activity_0zz3ygo\\\">\\n      <incoming>Flow_1jclsqm</incoming>\\n      <outgoing>Flow_0orbbsv</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1jclsqm\\\" sourceRef=\\\"Activity_1csocl1\\\" targetRef=\\\"Activity_0zz3ygo\\\" />\\n    <endEvent id=\\\"Event_1q0b0uw\\\">\\n      <incoming>Flow_0orbbsv</incoming>\\n    </endEvent>\\n    <sequenceFlow id=\\\"Flow_0orbbsv\\\" sourceRef=\\\"Activity_0zz3ygo\\\" targetRef=\\\"Event_1q0b0uw\\\" />\\n  </process>\\n  <bpmndi:BPMNDiagram id=\\\"BPMNDiagram_flow\\\">\\n    <bpmndi:BPMNPlane id=\\\"BPMNPlane_flow\\\" bpmnElement=\\\"flow_iwl19a3e\\\">\\n      <bpmndi:BPMNShape id=\\\"Event_0cm2h47_di\\\" bpmnElement=\\\"Event_0cm2h47\\\">\\n        <omgdc:Bounds x=\\\"-298\\\" y=\\\"12\\\" width=\\\"36\\\" height=\\\"36\\\" />\\n      </bpmndi:BPMNShape>\\n      <bpmndi:BPMNShape id=\\\"Activity_1xpzp9z_di\\\" bpmnElement=\\\"Activity_1xpzp9z\\\">\\n        <omgdc:Bounds x=\\\"-140\\\" y=\\\"-10\\\" width=\\\"', '{\"msg\":\"导入成功\",\"code\":200}', 0, NULL, '2025-09-28 17:15:55', 89);
INSERT INTO `sys_oper_log` VALUES (109, '删除流程', 3, 'com.ruoyi.flowable.controller.FlowDefinitionController.delete()', 'DELETE', 1, 'admin', '研发部门', '/flowable/definition/16', '172.31.0.215', '内网IP', '[\"16\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-28 17:16:06', 31);
INSERT INTO `sys_oper_log` VALUES (110, '角色管理', 2, 'com.ruoyi.web.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createTime\":\"2025-09-26 11:31:51\",\"dataScope\":\"2\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,100,1000,1001,1002,1003,1004,1005,1006,101,1007,1008,1009,1010,1011,102,1012,1013,1014,1015,103,1016,1017,1018,1019,104,1020,1021,1022,1023,1024,105,1025,1026,1027,1028,1029,106,1030,1031,1032,1033,1034,107,1035,1036,1037,1038,108,500,1039,1040,1041,501,1042,1043,1044,1045,2,109,1046,1047,1048,110,1049,1050,1051,1052,1053,1054,111,112,113,114,3,115,116,1055,1056,1057,1058,1059,1060,117,4,2020,2022,2027,2028,2030,2029,2034,2036,2037,2038,2039,2040,2041,2042,2043,2044,2045,2046,2047,2023,2026,2031,2032,2033,2024,2025],\"params\":{},\"remark\":\"普通角色\",\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:44:54', 42);
INSERT INTO `sys_oper_log` VALUES (111, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptId\":103,\"nickName\":\"weinayu\",\"params\":{},\"postIds\":[4],\"roleIds\":[2],\"status\":\"0\",\"userId\":3,\"userName\":\"weinayu\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:48:00', 117);
INSERT INTO `sys_oper_log` VALUES (112, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"nickName\":\"zhoujiazhi\",\"params\":{},\"postIds\":[4],\"roleIds\":[2],\"status\":\"0\",\"userId\":4,\"userName\":\"zhoujiazhi\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:48:20', 110);
INSERT INTO `sys_oper_log` VALUES (113, '用户管理', 2, 'com.ruoyi.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2025-09-30 09:48:20\",\"delFlag\":\"0\",\"deptId\":103,\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"zhoujiazhi\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[4],\"roleIds\":[2],\"roles\":[{\"admin\":false,\"dataScope\":\"2\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\"}],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":4,\"userName\":\"zhoujiazhi\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:48:31', 19);
INSERT INTO `sys_oper_log` VALUES (114, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptId\":103,\"nickName\":\"kongjuanjun\",\"params\":{},\"postIds\":[4],\"roleIds\":[2],\"status\":\"0\",\"userId\":5,\"userName\":\"kongjuanjun\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:48:59', 107);
INSERT INTO `sys_oper_log` VALUES (115, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptId\":103,\"nickName\":\"weileiming\",\"params\":{},\"postIds\":[4],\"roleIds\":[2],\"status\":\"0\",\"userId\":6,\"userName\":\"weileiming\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:49:34', 105);
INSERT INTO `sys_oper_log` VALUES (116, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptId\":103,\"nickName\":\"wuziqiang\",\"params\":{},\"postIds\":[4],\"roleIds\":[2],\"status\":\"0\",\"userId\":7,\"userName\":\"wuziqiang\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:50:36', 105);
INSERT INTO `sys_oper_log` VALUES (117, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptId\":104,\"nickName\":\"qixiuhan\",\"params\":{},\"postIds\":[3],\"roleIds\":[2],\"status\":\"0\",\"userId\":8,\"userName\":\"qixiuhan\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:51:09', 108);
INSERT INTO `sys_oper_log` VALUES (118, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptId\":104,\"nickName\":\"wuyunzhi\",\"params\":{},\"postIds\":[3],\"roleIds\":[2],\"status\":\"0\",\"userId\":9,\"userName\":\"wuyunzhi\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:51:40', 106);
INSERT INTO `sys_oper_log` VALUES (119, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptId\":103,\"nickName\":\"youruimin\",\"params\":{},\"postIds\":[2],\"roleIds\":[2],\"status\":\"0\",\"userId\":10,\"userName\":\"youruimin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:52:00', 108);
INSERT INTO `sys_oper_log` VALUES (120, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptId\":103,\"nickName\":\"fangleihui\",\"params\":{},\"postIds\":[2],\"roleIds\":[2],\"status\":\"0\",\"userId\":11,\"userName\":\"fangleihui\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:52:16', 107);
INSERT INTO `sys_oper_log` VALUES (121, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptId\":101,\"nickName\":\"guhanpeng\",\"params\":{},\"postIds\":[1],\"roleIds\":[2],\"status\":\"0\",\"userId\":12,\"userName\":\"guhanpeng\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:52:57', 105);
INSERT INTO `sys_oper_log` VALUES (122, '流程表单', 1, 'com.ruoyi.flowable.controller.SysFormController.add()', 'POST', 1, 'admin', '研发部门', '/flowable/form', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-09-30 17:53:51\",\"formContent\":\"{\\\"widgetList\\\":[{\\\"type\\\":\\\"input\\\",\\\"icon\\\":\\\"text-field\\\",\\\"formItemFlag\\\":true,\\\"options\\\":{\\\"name\\\":\\\"vacation_day\\\",\\\"label\\\":\\\"请假天数\\\",\\\"labelAlign\\\":\\\"\\\",\\\"type\\\":\\\"text\\\",\\\"defaultValue\\\":\\\"\\\",\\\"placeholder\\\":\\\"\\\",\\\"columnWidth\\\":\\\"200px\\\",\\\"size\\\":\\\"\\\",\\\"labelWidth\\\":null,\\\"labelHidden\\\":false,\\\"readonly\\\":false,\\\"disabled\\\":false,\\\"hidden\\\":false,\\\"clearable\\\":true,\\\"showPassword\\\":false,\\\"required\\\":false,\\\"requiredHint\\\":\\\"\\\",\\\"validation\\\":\\\"\\\",\\\"validationHint\\\":\\\"\\\",\\\"customClass\\\":[],\\\"labelIconClass\\\":null,\\\"labelIconPosition\\\":\\\"rear\\\",\\\"labelTooltip\\\":null,\\\"minLength\\\":null,\\\"maxLength\\\":null,\\\"showWordLimit\\\":false,\\\"prefixIcon\\\":\\\"\\\",\\\"suffixIcon\\\":\\\"\\\",\\\"appendButton\\\":false,\\\"appendButtonDisabled\\\":false,\\\"buttonIcon\\\":\\\"el-icon-search\\\",\\\"onCreated\\\":\\\"\\\",\\\"onMounted\\\":\\\"\\\",\\\"onInput\\\":\\\"\\\",\\\"onChange\\\":\\\"\\\",\\\"onFocus\\\":\\\"\\\",\\\"onBlur\\\":\\\"\\\",\\\"onValidate\\\":\\\"\\\",\\\"onAppendButtonClick\\\":\\\"\\\",\\\"prependText\\\":\\\"\\\",\\\"appendText\\\":\\\"\\\"},\\\"id\\\":\\\"input84705\\\"}],\\\"formConfig\\\":{\\\"modelName\\\":\\\"formData\\\",\\\"refName\\\":\\\"vForm\\\",\\\"rulesName\\\":\\\"rules\\\",\\\"labelWidth\\\":80,\\\"labelPosition\\\":\\\"left\\\",\\\"size\\\":\\\"\\\",\\\"labelAlign\\\":\\\"label-left-align\\\",\\\"cssCode\\\":\\\"\\\",\\\"customClass\\\":\\\"\\\",\\\"functions\\\":\\\"\\\",\\\"layoutType\\\":\\\"PC\\\",\\\"onFormCreated\\\":\\\"\\\",\\\"onFormMounted\\\":\\\"\\\",\\\"onFormDataChange\\\":\\\"\\\",\\\"onFormValidate\\\":\\\"\\\"}}\",\"formId\":1,\"formName\":\"请假表单\",\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 09:57:48', 12);
INSERT INTO `sys_oper_log` VALUES (123, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'admin', '研发部门', '/flowable/definition/save', '127.0.0.1', '内网IP', '{\"name\":\"项目经理\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:flowable=\\\"http://flowable.org/bpmn\\\" xmlns:di=\\\"http://www.omg.org/spec/DD/20100524/DI\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_udrsudec\\\" name=\\\"项目经理\\\">\\n    <startEvent id=\\\"Event_0nbd6es\\\" name=\\\"开始\\\">\\n      <outgoing>Flow_09hvkbs</outgoing>\\n    </startEvent>\\n    <userTask id=\\\"Activity_0of3hco\\\" name=\\\"申请人\\\">\\n      <incoming>Flow_09hvkbs</incoming>\\n      <outgoing>Flow_1pq5ice</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_09hvkbs\\\" sourceRef=\\\"Event_0nbd6es\\\" targetRef=\\\"Activity_0of3hco\\\" />\\n    <exclusiveGateway id=\\\"Gateway_1dkwzin\\\" name=\\\"请假天数判断\\\">\\n      <incoming>Flow_1pq5ice</incoming>\\n      <outgoing>Flow_1btfy8j</outgoing>\\n      <outgoing>Flow_1q27k5g</outgoing>\\n    </exclusiveGateway>\\n    <sequenceFlow id=\\\"Flow_1pq5ice\\\" sourceRef=\\\"Activity_0of3hco\\\" targetRef=\\\"Gateway_1dkwzin\\\" />\\n    <userTask id=\\\"Activity_08dpyve\\\" name=\\\"董事长\\\" flowable:assignee=\\\"12\\\" flowable:userType=\\\"assignee\\\" flowable:dataType=\\\"fixed\\\">\\n      <incoming>Flow_1btfy8j</incoming>\\n      <outgoing>Flow_07xojag</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1btfy8j\\\" name=\\\"大于等于3天\\\" sourceRef=\\\"Gateway_1dkwzin\\\" targetRef=\\\"Activity_08dpyve\\\">\\n      <conditionExpression xsi:type=\\\"tFormalExpression\\\">${ vaction_day &gt; 3 }</conditionExpression>\\n    </sequenceFlow>\\n    <userTask id=\\\"Activity_13xd1fq\\\" name=\\\"项目经理\\\" flowable:assignee=\\\"10\\\" flowable:userType=\\\"assignee\\\" flowable:dataType=\\\"fixed\\\">\\n      <incoming>Flow_1q27k5g</incoming>\\n      <outgoing>Flow_0hrcake</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1q27k5g\\\" name=\\\"小于等于3天\\\" so', '{\"msg\":\"导入成功\",\"code\":200}', 0, NULL, '2025-09-30 10:03:39', 150);
INSERT INTO `sys_oper_log` VALUES (124, '流程表单', 1, 'com.ruoyi.flowable.controller.SysFormController.addDeployForm()', 'POST', 1, 'admin', '研发部门', '/flowable/form/addDeployForm', '127.0.0.1', '内网IP', '{\"deployId\":\"20\",\"formId\":1,\"id\":1,\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 10:03:47', 13);
INSERT INTO `sys_oper_log` VALUES (125, '发起流程', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.start()', 'POST', 1, 'weinayu', '研发部门', '/flowable/definition/start/flow_udrsudec:1:23', '127.0.0.1', '内网IP', '\"flow_udrsudec:1:23\" {\"formJson\":{\"widgetList\":[{\"type\":\"input\",\"icon\":\"text-field\",\"formItemFlag\":true,\"options\":{\"name\":\"vacation_day\",\"label\":\"请假天数\",\"labelAlign\":\"\",\"type\":\"text\",\"defaultValue\":\"\",\"placeholder\":\"\",\"columnWidth\":\"200px\",\"size\":\"\",\"labelHidden\":false,\"readonly\":false,\"disabled\":false,\"hidden\":false,\"clearable\":true,\"showPassword\":false,\"required\":false,\"requiredHint\":\"\",\"validation\":\"\",\"validationHint\":\"\",\"customClass\":[],\"labelIconPosition\":\"rear\",\"showWordLimit\":false,\"prefixIcon\":\"\",\"suffixIcon\":\"\",\"appendButton\":false,\"appendButtonDisabled\":false,\"buttonIcon\":\"el-icon-search\",\"onCreated\":\"\",\"onMounted\":\"\",\"onInput\":\"\",\"onChange\":\"\",\"onFocus\":\"\",\"onBlur\":\"\",\"onValidate\":\"\",\"onAppendButtonClick\":\"\",\"prependText\":\"\",\"appendText\":\"\"},\"id\":\"input84705\"}],\"formConfig\":{\"modelName\":\"formData\",\"refName\":\"vForm\",\"rulesName\":\"rules\",\"labelWidth\":80,\"labelPosition\":\"left\",\"size\":\"\",\"labelAlign\":\"label-left-align\",\"cssCode\":\"\",\"customClass\":\"\",\"functions\":\"\",\"layoutType\":\"PC\",\"onFormCreated\":\"\",\"onFormMounted\":\"\",\"onFormDataChange\":\"\",\"onFormValidate\":\"\"}},\"vacation_day\":\"6\",\"INITIATOR\":3}', '{\"msg\":\"流程启动错误\",\"code\":500}', 0, NULL, '2025-09-30 10:04:57', 212);
INSERT INTO `sys_oper_log` VALUES (126, '发起流程', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.start()', 'POST', 1, 'weinayu', '研发部门', '/flowable/definition/start/flow_udrsudec:1:23', '127.0.0.1', '内网IP', '\"flow_udrsudec:1:23\" {\"formJson\":{\"widgetList\":[{\"type\":\"input\",\"icon\":\"text-field\",\"formItemFlag\":true,\"options\":{\"name\":\"vacation_day\",\"label\":\"请假天数\",\"labelAlign\":\"\",\"type\":\"text\",\"defaultValue\":\"\",\"placeholder\":\"\",\"columnWidth\":\"200px\",\"size\":\"\",\"labelHidden\":false,\"readonly\":false,\"disabled\":false,\"hidden\":false,\"clearable\":true,\"showPassword\":false,\"required\":false,\"requiredHint\":\"\",\"validation\":\"\",\"validationHint\":\"\",\"customClass\":[],\"labelIconPosition\":\"rear\",\"showWordLimit\":false,\"prefixIcon\":\"\",\"suffixIcon\":\"\",\"appendButton\":false,\"appendButtonDisabled\":false,\"buttonIcon\":\"el-icon-search\",\"onCreated\":\"\",\"onMounted\":\"\",\"onInput\":\"\",\"onChange\":\"\",\"onFocus\":\"\",\"onBlur\":\"\",\"onValidate\":\"\",\"onAppendButtonClick\":\"\",\"prependText\":\"\",\"appendText\":\"\"},\"id\":\"input84705\"}],\"formConfig\":{\"modelName\":\"formData\",\"refName\":\"vForm\",\"rulesName\":\"rules\",\"labelWidth\":80,\"labelPosition\":\"left\",\"size\":\"\",\"labelAlign\":\"label-left-align\",\"cssCode\":\"\",\"customClass\":\"\",\"functions\":\"\",\"layoutType\":\"PC\",\"onFormCreated\":\"\",\"onFormMounted\":\"\",\"onFormDataChange\":\"\",\"onFormValidate\":\"\"}},\"vacation_day\":\"6\",\"INITIATOR\":3}', '{\"msg\":\"流程启动错误\",\"code\":500}', 0, NULL, '2025-09-30 10:05:29', 60);
INSERT INTO `sys_oper_log` VALUES (127, '删除任务', 3, 'com.ruoyi.flowable.controller.FlowInstanceController.delete()', 'DELETE', 1, 'weinayu', '研发部门', '/flowable/instance/delete/40', '127.0.0.1', '内网IP', '[\"40\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 10:06:45', 86);
INSERT INTO `sys_oper_log` VALUES (128, '删除任务', 3, 'com.ruoyi.flowable.controller.FlowInstanceController.delete()', 'DELETE', 1, 'weinayu', '研发部门', '/flowable/instance/delete/24', '127.0.0.1', '内网IP', '[\"24\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 10:06:47', 53);
INSERT INTO `sys_oper_log` VALUES (129, '发起流程', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.start()', 'POST', 1, 'weinayu', '研发部门', '/flowable/definition/start/flow_udrsudec:1:23', '127.0.0.1', '内网IP', '\"flow_udrsudec:1:23\" {\"formJson\":{\"widgetList\":[{\"type\":\"input\",\"icon\":\"text-field\",\"formItemFlag\":true,\"options\":{\"name\":\"vacation_day\",\"label\":\"请假天数\",\"labelAlign\":\"\",\"type\":\"text\",\"defaultValue\":\"\",\"placeholder\":\"\",\"columnWidth\":\"200px\",\"size\":\"\",\"labelHidden\":false,\"readonly\":false,\"disabled\":false,\"hidden\":false,\"clearable\":true,\"showPassword\":false,\"required\":false,\"requiredHint\":\"\",\"validation\":\"\",\"validationHint\":\"\",\"customClass\":[],\"labelIconPosition\":\"rear\",\"showWordLimit\":false,\"prefixIcon\":\"\",\"suffixIcon\":\"\",\"appendButton\":false,\"appendButtonDisabled\":false,\"buttonIcon\":\"el-icon-search\",\"onCreated\":\"\",\"onMounted\":\"\",\"onInput\":\"\",\"onChange\":\"\",\"onFocus\":\"\",\"onBlur\":\"\",\"onValidate\":\"\",\"onAppendButtonClick\":\"\",\"prependText\":\"\",\"appendText\":\"\"},\"id\":\"input84705\"}],\"formConfig\":{\"modelName\":\"formData\",\"refName\":\"vForm\",\"rulesName\":\"rules\",\"labelWidth\":80,\"labelPosition\":\"left\",\"size\":\"\",\"labelAlign\":\"label-left-align\",\"cssCode\":\"\",\"customClass\":\"\",\"functions\":\"\",\"layoutType\":\"PC\",\"onFormCreated\":\"\",\"onFormMounted\":\"\",\"onFormDataChange\":\"\",\"onFormValidate\":\"\"}},\"vacation_day\":\"3\",\"INITIATOR\":3}', '{\"msg\":\"流程启动错误\",\"code\":500}', 0, NULL, '2025-09-30 10:06:57', 51);
INSERT INTO `sys_oper_log` VALUES (130, '删除任务', 3, 'com.ruoyi.flowable.controller.FlowInstanceController.delete()', 'DELETE', 1, 'weinayu', '研发部门', '/flowable/instance/delete/56', '127.0.0.1', '内网IP', '[\"56\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 10:25:54', 313);
INSERT INTO `sys_oper_log` VALUES (131, '发起流程', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.start()', 'POST', 1, 'weinayu', '研发部门', '/flowable/definition/start/flow_udrsudec:1:23', '127.0.0.1', '内网IP', '\"flow_udrsudec:1:23\" {\"formJson\":{\"widgetList\":[{\"type\":\"input\",\"icon\":\"text-field\",\"formItemFlag\":true,\"options\":{\"name\":\"vacation_day\",\"label\":\"请假天数\",\"labelAlign\":\"\",\"type\":\"text\",\"defaultValue\":\"\",\"placeholder\":\"\",\"columnWidth\":\"200px\",\"size\":\"\",\"labelHidden\":false,\"readonly\":false,\"disabled\":false,\"hidden\":false,\"clearable\":true,\"showPassword\":false,\"required\":false,\"requiredHint\":\"\",\"validation\":\"\",\"validationHint\":\"\",\"customClass\":[],\"labelIconPosition\":\"rear\",\"showWordLimit\":false,\"prefixIcon\":\"\",\"suffixIcon\":\"\",\"appendButton\":false,\"appendButtonDisabled\":false,\"buttonIcon\":\"el-icon-search\",\"onCreated\":\"\",\"onMounted\":\"\",\"onInput\":\"\",\"onChange\":\"\",\"onFocus\":\"\",\"onBlur\":\"\",\"onValidate\":\"\",\"onAppendButtonClick\":\"\",\"prependText\":\"\",\"appendText\":\"\"},\"id\":\"input84705\"}],\"formConfig\":{\"modelName\":\"formData\",\"refName\":\"vForm\",\"rulesName\":\"rules\",\"labelWidth\":80,\"labelPosition\":\"left\",\"size\":\"\",\"labelAlign\":\"label-left-align\",\"cssCode\":\"\",\"customClass\":\"\",\"functions\":\"\",\"layoutType\":\"PC\",\"onFormCreated\":\"\",\"onFormMounted\":\"\",\"onFormDataChange\":\"\",\"onFormValidate\":\"\"}},\"vacation_day\":\"3\",\"INITIATOR\":3}', '{\"msg\":\"流程启动错误\",\"code\":500}', 0, NULL, '2025-09-30 10:26:07', 6231);
INSERT INTO `sys_oper_log` VALUES (132, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'weinayu', '研发部门', '/flowable/definition/save', '127.0.0.1', '内网IP', '{\"name\":\"项目经理\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:flowable=\\\"http://flowable.org/bpmn\\\" xmlns:di=\\\"http://www.omg.org/spec/DD/20100524/DI\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_udrsudec\\\" name=\\\"项目经理\\\">\\n    <startEvent id=\\\"Event_0nbd6es\\\" name=\\\"开始\\\">\\n      <outgoing>Flow_09hvkbs</outgoing>\\n    </startEvent>\\n    <userTask id=\\\"Activity_0of3hco\\\" name=\\\"申请人\\\">\\n      <incoming>Flow_09hvkbs</incoming>\\n      <outgoing>Flow_1pq5ice</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_09hvkbs\\\" sourceRef=\\\"Event_0nbd6es\\\" targetRef=\\\"Activity_0of3hco\\\" />\\n    <exclusiveGateway id=\\\"Gateway_1dkwzin\\\" name=\\\"请假天数判断\\\">\\n      <incoming>Flow_1pq5ice</incoming>\\n      <outgoing>Flow_1btfy8j</outgoing>\\n      <outgoing>Flow_1q27k5g</outgoing>\\n    </exclusiveGateway>\\n    <sequenceFlow id=\\\"Flow_1pq5ice\\\" sourceRef=\\\"Activity_0of3hco\\\" targetRef=\\\"Gateway_1dkwzin\\\" />\\n    <userTask id=\\\"Activity_08dpyve\\\" name=\\\"董事长\\\" flowable:assignee=\\\"12\\\" flowable:userType=\\\"assignee\\\" flowable:dataType=\\\"fixed\\\">\\n      <incoming>Flow_1btfy8j</incoming>\\n      <outgoing>Flow_07xojag</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1btfy8j\\\" name=\\\"大于等于3天\\\" sourceRef=\\\"Gateway_1dkwzin\\\" targetRef=\\\"Activity_08dpyve\\\">\\n      <conditionExpression xsi:type=\\\"tFormalExpression\\\">${ vacation_day &gt; 3 }</conditionExpression>\\n    </sequenceFlow>\\n    <userTask id=\\\"Activity_13xd1fq\\\" name=\\\"项目经理\\\" flowable:assignee=\\\"10\\\" flowable:userType=\\\"assignee\\\" flowable:dataType=\\\"fixed\\\">\\n      <incoming>Flow_1q27k5g</incoming>\\n      <outgoing>Flow_0hrcake</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1q27k5g\\\" name=\\\"小于等于3天\\\" s', '{\"msg\":\"导入成功\",\"code\":200}', 0, NULL, '2025-09-30 10:27:06', 342);
INSERT INTO `sys_oper_log` VALUES (133, '删除流程', 3, 'com.ruoyi.flowable.controller.FlowDefinitionController.delete()', 'DELETE', 1, 'weinayu', '研发部门', '/flowable/definition/20', '127.0.0.1', '内网IP', '[\"20\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 10:27:12', 112);
INSERT INTO `sys_oper_log` VALUES (134, '流程表单', 1, 'com.ruoyi.flowable.controller.SysFormController.addDeployForm()', 'POST', 1, 'weinayu', '研发部门', '/flowable/form/addDeployForm', '127.0.0.1', '内网IP', '{\"deployId\":\"2517\",\"formId\":1,\"id\":2,\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 10:27:27', 12);
INSERT INTO `sys_oper_log` VALUES (135, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'weinayu', '研发部门', '/flowable/definition/save', '127.0.0.1', '内网IP', '{\"name\":\"项目经理\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:flowable=\\\"http://flowable.org/bpmn\\\" xmlns:di=\\\"http://www.omg.org/spec/DD/20100524/DI\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_udrsudec\\\" name=\\\"项目经理\\\">\\n    <startEvent id=\\\"Event_0nbd6es\\\" name=\\\"开始\\\">\\n      <outgoing>Flow_09hvkbs</outgoing>\\n    </startEvent>\\n    <userTask id=\\\"Activity_0of3hco\\\" name=\\\"申请人\\\">\\n      <incoming>Flow_09hvkbs</incoming>\\n      <outgoing>Flow_1pq5ice</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_09hvkbs\\\" sourceRef=\\\"Event_0nbd6es\\\" targetRef=\\\"Activity_0of3hco\\\" />\\n    <exclusiveGateway id=\\\"Gateway_1dkwzin\\\" name=\\\"请假天数判断\\\">\\n      <incoming>Flow_1pq5ice</incoming>\\n      <outgoing>Flow_1btfy8j</outgoing>\\n      <outgoing>Flow_1q27k5g</outgoing>\\n    </exclusiveGateway>\\n    <sequenceFlow id=\\\"Flow_1pq5ice\\\" sourceRef=\\\"Activity_0of3hco\\\" targetRef=\\\"Gateway_1dkwzin\\\" />\\n    <userTask id=\\\"Activity_08dpyve\\\" name=\\\"董事长\\\" flowable:assignee=\\\"12\\\" flowable:userType=\\\"assignee\\\" flowable:dataType=\\\"fixed\\\">\\n      <incoming>Flow_1btfy8j</incoming>\\n      <outgoing>Flow_07xojag</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1btfy8j\\\" name=\\\"大于等于3天\\\" sourceRef=\\\"Gateway_1dkwzin\\\" targetRef=\\\"Activity_08dpyve\\\">\\n      <conditionExpression xsi:type=\\\"tFormalExpression\\\">${ vacation_day &gt; \'3\' }</conditionExpression>\\n    </sequenceFlow>\\n    <userTask id=\\\"Activity_13xd1fq\\\" name=\\\"项目经理\\\" flowable:assignee=\\\"10\\\" flowable:userType=\\\"assignee\\\" flowable:dataType=\\\"fixed\\\">\\n      <incoming>Flow_1q27k5g</incoming>\\n      <outgoing>Flow_0hrcake</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1q27k5g\\\" name=\\\"小于等于3天\\\"', '{\"msg\":\"导入成功\",\"code\":200}', 0, NULL, '2025-09-30 10:28:33', 185);
INSERT INTO `sys_oper_log` VALUES (136, '流程表单', 1, 'com.ruoyi.flowable.controller.SysFormController.addDeployForm()', 'POST', 1, 'weinayu', '研发部门', '/flowable/form/addDeployForm', '127.0.0.1', '内网IP', '{\"deployId\":\"2521\",\"formId\":1,\"id\":3,\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 10:28:38', 4);
INSERT INTO `sys_oper_log` VALUES (137, '删除流程', 3, 'com.ruoyi.flowable.controller.FlowDefinitionController.delete()', 'DELETE', 1, 'weinayu', '研发部门', '/flowable/definition/2517', '127.0.0.1', '内网IP', '[\"2517\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 10:28:40', 19);
INSERT INTO `sys_oper_log` VALUES (138, '发起流程', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.start()', 'POST', 1, 'weinayu', '研发部门', '/flowable/definition/start/flow_udrsudec:3:2524', '127.0.0.1', '内网IP', '\"flow_udrsudec:3:2524\" {\"formJson\":{\"widgetList\":[{\"type\":\"input\",\"icon\":\"text-field\",\"formItemFlag\":true,\"options\":{\"name\":\"vacation_day\",\"label\":\"请假天数\",\"labelAlign\":\"\",\"type\":\"text\",\"defaultValue\":\"\",\"placeholder\":\"\",\"columnWidth\":\"200px\",\"size\":\"\",\"labelHidden\":false,\"readonly\":false,\"disabled\":false,\"hidden\":false,\"clearable\":true,\"showPassword\":false,\"required\":false,\"requiredHint\":\"\",\"validation\":\"\",\"validationHint\":\"\",\"customClass\":[],\"labelIconPosition\":\"rear\",\"showWordLimit\":false,\"prefixIcon\":\"\",\"suffixIcon\":\"\",\"appendButton\":false,\"appendButtonDisabled\":false,\"buttonIcon\":\"el-icon-search\",\"onCreated\":\"\",\"onMounted\":\"\",\"onInput\":\"\",\"onChange\":\"\",\"onFocus\":\"\",\"onBlur\":\"\",\"onValidate\":\"\",\"onAppendButtonClick\":\"\",\"prependText\":\"\",\"appendText\":\"\"},\"id\":\"input84705\"}],\"formConfig\":{\"modelName\":\"formData\",\"refName\":\"vForm\",\"rulesName\":\"rules\",\"labelWidth\":80,\"labelPosition\":\"left\",\"size\":\"\",\"labelAlign\":\"label-left-align\",\"cssCode\":\"\",\"customClass\":\"\",\"functions\":\"\",\"layoutType\":\"PC\",\"onFormCreated\":\"\",\"onFormMounted\":\"\",\"onFormDataChange\":\"\",\"onFormValidate\":\"\"}},\"vacation_day\":\"8\",\"INITIATOR\":3}', '{\"msg\":\"流程启动成功\",\"code\":200}', 0, NULL, '2025-09-30 10:28:59', 8000);
INSERT INTO `sys_oper_log` VALUES (139, '审批任务', 2, 'com.ruoyi.flowable.controller.FlowTaskController.complete()', 'POST', 1, 'guhanpeng', '深圳总公司', '/flowable/task/complete', '127.0.0.1', '内网IP', '{\"comment\":\"同意\",\"instanceId\":\"2525\",\"targetKey\":\"\",\"taskId\":\"2543\",\"variables\":{\"vacation_day\":\"8\",\"formJson\":{\"widgetList\":[{\"type\":\"input\",\"icon\":\"text-field\",\"formItemFlag\":true,\"options\":{\"name\":\"vacation_day\",\"label\":\"请假天数\",\"labelAlign\":\"\",\"type\":\"text\",\"defaultValue\":\"\",\"placeholder\":\"\",\"columnWidth\":\"200px\",\"size\":\"\",\"labelHidden\":false,\"readonly\":false,\"disabled\":true,\"hidden\":false,\"clearable\":true,\"showPassword\":false,\"required\":false,\"requiredHint\":\"\",\"validation\":\"\",\"validationHint\":\"\",\"customClass\":[],\"labelIconPosition\":\"rear\",\"showWordLimit\":false,\"prefixIcon\":\"\",\"suffixIcon\":\"\",\"appendButton\":false,\"appendButtonDisabled\":false,\"buttonIcon\":\"el-icon-search\",\"onCreated\":\"\",\"onMounted\":\"\",\"onInput\":\"\",\"onChange\":\"\",\"onFocus\":\"\",\"onBlur\":\"\",\"onValidate\":\"\",\"onAppendButtonClick\":\"\",\"prependText\":\"\",\"appendText\":\"\"},\"id\":\"input84705\"}],\"formConfig\":{\"modelName\":\"formData\",\"refName\":\"vForm\",\"rulesName\":\"rules\",\"labelWidth\":80,\"labelPosition\":\"left\",\"size\":\"\",\"labelAlign\":\"label-left-align\",\"cssCode\":\"\",\"customClass\":\"\",\"functions\":\"\",\"layoutType\":\"PC\",\"onFormCreated\":\"\",\"onFormMounted\":\"\",\"onFormDataChange\":\"\",\"onFormValidate\":\"\"}}}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 10:42:55', 60);
INSERT INTO `sys_oper_log` VALUES (140, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'admin', '研发部门', '/flowable/definition/save', '127.0.0.1', '内网IP', '{\"name\":\"请假申请\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:flowable=\\\"http://flowable.org/bpmn\\\" xmlns:di=\\\"http://www.omg.org/spec/DD/20100524/DI\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_udrsudec\\\" name=\\\"请假申请\\\">\\n    <startEvent id=\\\"Event_0nbd6es\\\" name=\\\"开始\\\">\\n      <outgoing>Flow_09hvkbs</outgoing>\\n    </startEvent>\\n    <userTask id=\\\"Activity_0of3hco\\\" name=\\\"申请人\\\">\\n      <incoming>Flow_09hvkbs</incoming>\\n      <outgoing>Flow_1pq5ice</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_09hvkbs\\\" sourceRef=\\\"Event_0nbd6es\\\" targetRef=\\\"Activity_0of3hco\\\" />\\n    <exclusiveGateway id=\\\"Gateway_1dkwzin\\\" name=\\\"请假天数判断\\\">\\n      <incoming>Flow_1pq5ice</incoming>\\n      <outgoing>Flow_1btfy8j</outgoing>\\n      <outgoing>Flow_1q27k5g</outgoing>\\n    </exclusiveGateway>\\n    <sequenceFlow id=\\\"Flow_1pq5ice\\\" sourceRef=\\\"Activity_0of3hco\\\" targetRef=\\\"Gateway_1dkwzin\\\" />\\n    <userTask id=\\\"Activity_08dpyve\\\" name=\\\"董事长\\\" flowable:assignee=\\\"12\\\" flowable:userType=\\\"assignee\\\" flowable:dataType=\\\"fixed\\\">\\n      <incoming>Flow_1btfy8j</incoming>\\n      <outgoing>Flow_07xojag</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1btfy8j\\\" name=\\\"大于等于3天\\\" sourceRef=\\\"Gateway_1dkwzin\\\" targetRef=\\\"Activity_08dpyve\\\">\\n      <conditionExpression xsi:type=\\\"tFormalExpression\\\">${ vacation_day &gt; \'3\' }</conditionExpression>\\n    </sequenceFlow>\\n    <userTask id=\\\"Activity_13xd1fq\\\" name=\\\"项目经理\\\" flowable:assignee=\\\"10\\\" flowable:userType=\\\"assignee\\\" flowable:dataType=\\\"fixed\\\">\\n      <incoming>Flow_1q27k5g</incoming>\\n      <outgoing>Flow_0hrcake</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1q27k5g\\\" name=\\\"小于等于3天\\\"', '{\"msg\":\"导入成功\",\"code\":200}', 0, NULL, '2025-09-30 13:46:25', 189);
INSERT INTO `sys_oper_log` VALUES (141, '流程表单', 1, 'com.ruoyi.flowable.controller.SysFormController.addDeployForm()', 'POST', 1, 'admin', '研发部门', '/flowable/form/addDeployForm', '127.0.0.1', '内网IP', '{\"deployId\":\"2550\",\"formId\":1,\"id\":4,\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 13:46:30', 3);
INSERT INTO `sys_oper_log` VALUES (142, '激活/挂起流程', 2, 'com.ruoyi.flowable.controller.FlowDefinitionController.updateState()', 'PUT', 1, 'admin', '研发部门', '/flowable/definition/updateState', '127.0.0.1', '内网IP', '{\"state\":\"2\",\"deployId\":\"2521\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-30 13:46:33', 48);
INSERT INTO `sys_oper_log` VALUES (143, '发起流程', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.start()', 'POST', 1, 'weinayu', '研发部门', '/flowable/definition/start/flow_udrsudec:4:2553', '127.0.0.1', '内网IP', '\"flow_udrsudec:4:2553\" {\"formJson\":{\"widgetList\":[{\"type\":\"input\",\"icon\":\"text-field\",\"formItemFlag\":true,\"options\":{\"name\":\"vacation_day\",\"label\":\"请假天数\",\"labelAlign\":\"\",\"type\":\"text\",\"defaultValue\":\"\",\"placeholder\":\"\",\"columnWidth\":\"200px\",\"size\":\"\",\"labelHidden\":false,\"readonly\":false,\"disabled\":false,\"hidden\":false,\"clearable\":true,\"showPassword\":false,\"required\":false,\"requiredHint\":\"\",\"validation\":\"\",\"validationHint\":\"\",\"customClass\":[],\"labelIconPosition\":\"rear\",\"showWordLimit\":false,\"prefixIcon\":\"\",\"suffixIcon\":\"\",\"appendButton\":false,\"appendButtonDisabled\":false,\"buttonIcon\":\"el-icon-search\",\"onCreated\":\"\",\"onMounted\":\"\",\"onInput\":\"\",\"onChange\":\"\",\"onFocus\":\"\",\"onBlur\":\"\",\"onValidate\":\"\",\"onAppendButtonClick\":\"\",\"prependText\":\"\",\"appendText\":\"\"},\"id\":\"input84705\"}],\"formConfig\":{\"modelName\":\"formData\",\"refName\":\"vForm\",\"rulesName\":\"rules\",\"labelWidth\":80,\"labelPosition\":\"left\",\"size\":\"\",\"labelAlign\":\"label-left-align\",\"cssCode\":\"\",\"customClass\":\"\",\"functions\":\"\",\"layoutType\":\"PC\",\"onFormCreated\":\"\",\"onFormMounted\":\"\",\"onFormDataChange\":\"\",\"onFormValidate\":\"\"}},\"vacation_day\":\"2\",\"INITIATOR\":3}', '{\"msg\":\"流程启动成功\",\"code\":200}', 0, NULL, '2025-09-30 13:48:24', 109);
INSERT INTO `sys_oper_log` VALUES (144, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'admin', '研发部门', '/flowable/definition/save', '127.0.0.1', '内网IP', '{\"name\":\"flow_mmjzmuzc\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:di=\\\"http://www.omg.org/spec/DD/20100524/DI\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_971gbu2s\\\" name=\\\"flow_mmjzmuzc\\\">\\n    <startEvent id=\\\"Event_0qfu3oa\\\" name=\\\"开始\\\">\\n      <outgoing>Flow_0oqbx61</outgoing>\\n    </startEvent>\\n    <userTask id=\\\"Activity_11j21zy\\\" name=\\\"申请人\\\">\\n      <incoming>Flow_0oqbx61</incoming>\\n      <outgoing>Flow_1mxle75</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_0oqbx61\\\" sourceRef=\\\"Event_0qfu3oa\\\" targetRef=\\\"Activity_11j21zy\\\" />\\n    <exclusiveGateway id=\\\"Gateway_19qnttk\\\">\\n      <incoming>Flow_1mxle75</incoming>\\n      <outgoing>Flow_1rh9lz5</outgoing>\\n      <outgoing>Flow_0v715r0</outgoing>\\n    </exclusiveGateway>\\n    <sequenceFlow id=\\\"Flow_1mxle75\\\" sourceRef=\\\"Activity_11j21zy\\\" targetRef=\\\"Gateway_19qnttk\\\" />\\n    <userTask id=\\\"Activity_1pk5gd4\\\" name=\\\"部门主管\\\">\\n      <incoming>Flow_1rh9lz5</incoming>\\n      <outgoing>Flow_1fcjwlj</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1rh9lz5\\\" sourceRef=\\\"Gateway_19qnttk\\\" targetRef=\\\"Activity_1pk5gd4\\\" />\\n    <userTask id=\\\"Activity_0be9ipl\\\" name=\\\"经理\\\">\\n      <incoming>Flow_0v715r0</incoming>\\n      <outgoing>Flow_17u25oy</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_0v715r0\\\" sourceRef=\\\"Gateway_19qnttk\\\" targetRef=\\\"Activity_0be9ipl\\\" />\\n    <userTask id=\\\"Activity_03acutf\\\" name=\\\"人事\\\">\\n      <incoming>Flow_17u25oy</incoming>\\n      <incoming>Flow_1fcjwlj</incoming>\\n      <outgoing>Flow_1pj2esm</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_17u25oy\\\" sourceRef=\\\"Activity_0be9ipl\\\" targetRef=\\\"Activity_03acutf\\\" />\\n    <end', '{\"msg\":\"导入成功\",\"code\":200}', 0, NULL, '2025-11-13 15:42:15', 592);
INSERT INTO `sys_oper_log` VALUES (145, '流程定义', 1, 'com.ruoyi.flowable.controller.FlowDefinitionController.save()', 'POST', 1, 'admin', '研发部门', '/flowable/definition/save', '127.0.0.1', '内网IP', '{\"name\":\"flow_mmjzmuzc\",\"xml\":\"<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>\\n<definitions xmlns=\\\"http://www.omg.org/spec/BPMN/20100524/MODEL\\\" xmlns:xsi=\\\"http://www.w3.org/2001/XMLSchema-instance\\\" xmlns:bpmndi=\\\"http://www.omg.org/spec/BPMN/20100524/DI\\\" xmlns:omgdc=\\\"http://www.omg.org/spec/DD/20100524/DC\\\" xmlns:di=\\\"http://www.omg.org/spec/DD/20100524/DI\\\" xmlns:xsd=\\\"http://www.w3.org/2001/XMLSchema\\\" targetNamespace=\\\"http://www.flowable.org/processdef\\\">\\n  <process id=\\\"flow_971gbu2s\\\" name=\\\"flow_mmjzmuzc\\\">\\n    <startEvent id=\\\"Event_0qfu3oa\\\" name=\\\"开始\\\">\\n      <outgoing>Flow_0oqbx61</outgoing>\\n    </startEvent>\\n    <userTask id=\\\"Activity_11j21zy\\\" name=\\\"申请人\\\">\\n      <incoming>Flow_0oqbx61</incoming>\\n      <outgoing>Flow_1mxle75</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_0oqbx61\\\" sourceRef=\\\"Event_0qfu3oa\\\" targetRef=\\\"Activity_11j21zy\\\" />\\n    <exclusiveGateway id=\\\"Gateway_19qnttk\\\">\\n      <incoming>Flow_1mxle75</incoming>\\n      <outgoing>Flow_1rh9lz5</outgoing>\\n      <outgoing>Flow_0v715r0</outgoing>\\n    </exclusiveGateway>\\n    <sequenceFlow id=\\\"Flow_1mxle75\\\" sourceRef=\\\"Activity_11j21zy\\\" targetRef=\\\"Gateway_19qnttk\\\" />\\n    <userTask id=\\\"Activity_1pk5gd4\\\" name=\\\"部门主管\\\">\\n      <incoming>Flow_1rh9lz5</incoming>\\n      <outgoing>Flow_1fcjwlj</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_1rh9lz5\\\" sourceRef=\\\"Gateway_19qnttk\\\" targetRef=\\\"Activity_1pk5gd4\\\" />\\n    <userTask id=\\\"Activity_0be9ipl\\\" name=\\\"经理\\\">\\n      <incoming>Flow_0v715r0</incoming>\\n      <outgoing>Flow_17u25oy</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_0v715r0\\\" sourceRef=\\\"Gateway_19qnttk\\\" targetRef=\\\"Activity_0be9ipl\\\" />\\n    <userTask id=\\\"Activity_03acutf\\\" name=\\\"人事\\\">\\n      <incoming>Flow_17u25oy</incoming>\\n      <incoming>Flow_1fcjwlj</incoming>\\n      <outgoing>Flow_1pj2esm</outgoing>\\n    </userTask>\\n    <sequenceFlow id=\\\"Flow_17u25oy\\\" sourceRef=\\\"Activity_0be9ipl\\\" targetRef=\\\"Activity_03acutf\\\" />\\n    <end', '{\"msg\":\"导入成功\",\"code\":200}', 0, NULL, '2025-11-13 15:46:59', 111242);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int(4) NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2025-09-26 11:31:51', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2025-09-26 11:31:51', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int(4) NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2025-09-26 11:31:51', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2025-09-26 11:31:51', 'admin', '2025-09-30 09:44:54', '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);
INSERT INTO `sys_role_menu` VALUES (2, 2020);
INSERT INTO `sys_role_menu` VALUES (2, 2022);
INSERT INTO `sys_role_menu` VALUES (2, 2023);
INSERT INTO `sys_role_menu` VALUES (2, 2024);
INSERT INTO `sys_role_menu` VALUES (2, 2025);
INSERT INTO `sys_role_menu` VALUES (2, 2026);
INSERT INTO `sys_role_menu` VALUES (2, 2027);
INSERT INTO `sys_role_menu` VALUES (2, 2028);
INSERT INTO `sys_role_menu` VALUES (2, 2029);
INSERT INTO `sys_role_menu` VALUES (2, 2030);
INSERT INTO `sys_role_menu` VALUES (2, 2031);
INSERT INTO `sys_role_menu` VALUES (2, 2032);
INSERT INTO `sys_role_menu` VALUES (2, 2033);
INSERT INTO `sys_role_menu` VALUES (2, 2034);
INSERT INTO `sys_role_menu` VALUES (2, 2036);
INSERT INTO `sys_role_menu` VALUES (2, 2037);
INSERT INTO `sys_role_menu` VALUES (2, 2038);
INSERT INTO `sys_role_menu` VALUES (2, 2039);
INSERT INTO `sys_role_menu` VALUES (2, 2040);
INSERT INTO `sys_role_menu` VALUES (2, 2041);
INSERT INTO `sys_role_menu` VALUES (2, 2042);
INSERT INTO `sys_role_menu` VALUES (2, 2043);
INSERT INTO `sys_role_menu` VALUES (2, 2044);
INSERT INTO `sys_role_menu` VALUES (2, 2045);
INSERT INTO `sys_role_menu` VALUES (2, 2046);
INSERT INTO `sys_role_menu` VALUES (2, 2047);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint(20) NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '若依', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-04-16 20:35:46', 'admin', '2025-09-26 11:31:51', '', '2026-04-16 20:35:45', '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-09-26 11:31:51', 'admin', '2025-09-26 11:31:51', '', NULL, '测试员');
INSERT INTO `sys_user` VALUES (3, 103, 'weinayu', 'weinayu', '00', '', '', '0', '', '$2a$10$m.GBpYQZDPLmCHkOaIkFBOiTpMvTjbvx.BQt3q2SRRvKRP.B13s/6', '0', '0', '127.0.0.1', '2025-09-30 14:52:49', 'admin', '2025-09-30 09:48:00', '', '2025-09-30 14:52:49', NULL);
INSERT INTO `sys_user` VALUES (4, 103, 'zhoujiazhi', 'zhoujiazhi', '00', '', '', '0', '', '$2a$10$OFw3w2f2r.x5m8xbB/9DSOJpXOn6zNVk4jiSXXwcgt0ZKEWkBf.b.', '0', '0', '', NULL, 'admin', '2025-09-30 09:48:20', 'admin', '2025-09-30 09:48:31', NULL);
INSERT INTO `sys_user` VALUES (5, 103, 'kongjuanjun', 'kongjuanjun', '00', '', '', '0', '', '$2a$10$lK7KLjVgE/Q43yYYGTn/v.dptJZIhfRWozwKcUqSsXj/rfBKdP8AG', '0', '0', '', NULL, 'admin', '2025-09-30 09:48:59', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (6, 103, 'weileiming', 'weileiming', '00', '', '', '0', '', '$2a$10$9d78I5dtK1EYKzEVq.BfUeA8KO/vKzv879j/fe0BTgdjzvUwB/h9a', '0', '0', '', NULL, 'admin', '2025-09-30 09:49:34', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (7, 103, 'wuziqiang', 'wuziqiang', '00', '', '', '0', '', '$2a$10$LhS1S05N0ASfqWbdCt/N5u8aXKyRk/9o5HF4eC4jv.9xfnzKvveBG', '0', '0', '', NULL, 'admin', '2025-09-30 09:50:36', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (8, 104, 'qixiuhan', 'qixiuhan', '00', '', '', '0', '', '$2a$10$CHcoS5Mi2DEtzSEbHBx.xO8qGbMF6vGUJ6.Ie0VH7ty7lX0oc0OSi', '0', '0', '', NULL, 'admin', '2025-09-30 09:51:09', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (9, 104, 'wuyunzhi', 'wuyunzhi', '00', '', '', '0', '', '$2a$10$YEp.UjX8Gwgs1JXBfam3NOVKoY7qwKeZVoIGfhThE/1p4IfyZ45D.', '0', '0', '', NULL, 'admin', '2025-09-30 09:51:40', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (10, 103, 'youruimin', 'youruimin', '00', '', '', '0', '', '$2a$10$vwbKsoVjxz1o/VJ6qAOsdO3DCh6XNU5bHHwO/S7xY.83cI7sGarui', '0', '0', '', NULL, 'admin', '2025-09-30 09:52:00', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (11, 103, 'fangleihui', 'fangleihui', '00', '', '', '0', '', '$2a$10$Bxd0ae6OHdA/qBaodOVfTu0qyDV9/J6tIGiP2dozlchuZoFjyoSyS', '0', '0', '', NULL, 'admin', '2025-09-30 09:52:16', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (12, 101, 'guhanpeng', 'guhanpeng', '00', '', '', '0', '', '$2a$10$g7Zx3C4p8YVxj2FH5DyKPeAeS4SjTDBI3FxGUaGjF9bDY5dUGRZC2', '0', '0', '127.0.0.1', '2025-09-30 10:29:58', 'admin', '2025-09-30 09:52:57', '', '2025-09-30 10:29:57', NULL);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);
INSERT INTO `sys_user_post` VALUES (3, 4);
INSERT INTO `sys_user_post` VALUES (4, 4);
INSERT INTO `sys_user_post` VALUES (5, 4);
INSERT INTO `sys_user_post` VALUES (6, 4);
INSERT INTO `sys_user_post` VALUES (7, 4);
INSERT INTO `sys_user_post` VALUES (8, 3);
INSERT INTO `sys_user_post` VALUES (9, 3);
INSERT INTO `sys_user_post` VALUES (10, 2);
INSERT INTO `sys_user_post` VALUES (11, 2);
INSERT INTO `sys_user_post` VALUES (12, 1);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (3, 2);
INSERT INTO `sys_user_role` VALUES (4, 2);
INSERT INTO `sys_user_role` VALUES (5, 2);
INSERT INTO `sys_user_role` VALUES (6, 2);
INSERT INTO `sys_user_role` VALUES (7, 2);
INSERT INTO `sys_user_role` VALUES (8, 2);
INSERT INTO `sys_user_role` VALUES (9, 2);
INSERT INTO `sys_user_role` VALUES (10, 2);
INSERT INTO `sys_user_role` VALUES (11, 2);
INSERT INTO `sys_user_role` VALUES (12, 2);

SET FOREIGN_KEY_CHECKS = 1;
