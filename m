From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests: set proper derivation names for various tests
Date: Tue, 14 Oct 2025 18:01:25 +0000
Message-ID: <452014.patch.4c045043325f@nixpkgs.nixlore.dev>
In-Reply-To: <452014@nixpkgs.nixlore.dev>
References: <452014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452014/commits/4c045043325fa228c775707fd284984fba08d208
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/akkoma.nix                        |  2 +-
 nixos/tests/all-tests.nix                     | 22 +++++++++++++++++--
 nixos/tests/avahi.nix                         |  3 ++-
 nixos/tests/bird.nix                          |  3 ++-
 nixos/tests/clickhouse/base.nix               |  2 +-
 nixos/tests/clickhouse/kafka.nix              |  2 +-
 nixos/tests/clickhouse/keeper.nix             |  2 +-
 nixos/tests/clickhouse/s3.nix                 |  2 +-
 nixos/tests/discourse.nix                     |  2 +-
 nixos/tests/forgejo.nix                       |  2 +-
 nixos/tests/fsck.nix                          |  4 ++--
 nixos/tests/garage/basic.nix                  |  2 +-
 nixos/tests/garage/with-3node-replication.nix |  2 +-
 nixos/tests/hadoop/hadoop.nix                 |  2 +-
 nixos/tests/hadoop/hbase.nix                  |  2 +-
 nixos/tests/hadoop/hdfs.nix                   |  2 +-
 nixos/tests/hadoop/yarn.nix                   |  2 +-
 nixos/tests/hbase.nix                         |  9 ++++++--
 nixos/tests/hibernate.nix                     |  2 +-
 nixos/tests/mongodb.nix                       |  9 ++++++--
 nixos/tests/ncps.nix                          |  3 ++-
 nixos/tests/nfs/simple.nix                    |  2 +-
 nixos/tests/nixos-rebuild-target-host.nix     |  2 +-
 nixos/tests/odoo/single-process.nix           |  2 +-
 nixos/tests/printing.nix                      |  3 ++-
 nixos/tests/qgis.nix                          |  2 +-
 nixos/tests/varnish.nix                       |  2 +-
 27 files changed, 63 insertions(+), 31 deletions(-)

diff --git a/nixos/tests/akkoma.nix b/nixos/tests/akkoma.nix
index 743e591ec039..99d7dcc0774f 100644
--- a/nixos/tests/akkoma.nix
+++ b/nixos/tests/akkoma.nix
@@ -129,7 +129,7 @@ let
     };
 in
 {
-  name = "akkoma";
+  name = "akkoma-${if confined then "confined" else "nonconfined"}";
   nodes = {
     client-a =
       { ... }:
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1bda1b0f5236..db3c9d0bcc27 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -285,10 +285,12 @@ in
   };
   bind = runTest ./bind.nix;
   bird2 = import ./bird.nix {
+    inherit (pkgs) lib;
     inherit runTest;
     package = pkgs.bird2;
   };
   bird3 = import ./bird.nix {
+    inherit (pkgs) lib;
     inherit runTest;
     package = pkgs.bird3;
   };
@@ -1051,11 +1053,18 @@ in
   mollysocket = runTest ./mollysocket.nix;
   monado = runTest ./monado.nix;
   monetdb = runTest ./monetdb.nix;
-  mongodb = runTest ./mongodb.nix;
+  mongodb = runTest (
+    { config, ... }:
+    {
+      imports = [ ./mongodb.nix ];
+      _module.args.testName = "mongodb";
+    }
+  );
   mongodb-ce = runTest (
     { config, ... }:
     {
       imports = [ ./mongodb.nix ];
+      _module.args.testName = "mongodb-ce";
       defaults.services.mongodb.package = config.node.pkgs.mongodb-ce;
     }
   );
@@ -1105,13 +1114,18 @@ in
   navidrome = runTest ./navidrome.nix;
   nbd = runTest ./nbd.nix;
   ncdns = runTest ./ncdns.nix;
-  ncps = runTest ./ncps.nix;
+  ncps = runTest {
+    imports = [ ./ncps.nix ];
+    _module.args.testName = "ncps";
+  };
   ncps-custom-sqlite-directory = runTest {
     imports = [ ./ncps.nix ];
+    _module.args.testName = "ncps-custom-sqlite-directory";
     defaults.services.ncps.cache.databaseURL = "sqlite:/path/to/ncps/db.sqlite";
   };
   ncps-custom-storage-local = runTest {
     imports = [ ./ncps.nix ];
+    _module.args.testName = "ncps-custom-storage-local";
     defaults.services.ncps.cache.storage.local = "/path/to/ncps";
   };
   ncps-ha-pg-redis = runTest ./ncps-ha-pg-redis.nix;
@@ -1405,21 +1419,25 @@ in
   pretix = runTest ./web-apps/pretix.nix;
   printing-service = runTest {
     imports = [ ./printing.nix ];
+    _module.args.testName = "printing-service";
     _module.args.socket = false;
     _module.args.listenTcp = true;
   };
   printing-service-notcp = runTest {
     imports = [ ./printing.nix ];
+    _module.args.testName = "printing-service-notcp";
     _module.args.socket = false;
     _module.args.listenTcp = false;
   };
   printing-socket = runTest {
     imports = [ ./printing.nix ];
+    _module.args.testName = "printing-socket";
     _module.args.socket = true;
     _module.args.listenTcp = true;
   };
   printing-socket-notcp = runTest {
     imports = [ ./printing.nix ];
+    _module.args.testName = "printing-socket-notcp";
     _module.args.socket = true;
     _module.args.listenTcp = false;
   };
diff --git a/nixos/tests/avahi.nix b/nixos/tests/avahi.nix
index 9568c4fffb55..5fe004698c0b 100644
--- a/nixos/tests/avahi.nix
+++ b/nixos/tests/avahi.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   pkgs,
   # bool: whether to use networkd in the tests
   networkd ? false,
@@ -7,7 +8,7 @@
 
 # Test whether `avahi-daemon' and `libnss-mdns' work as expected.
 {
-  name = "avahi";
+  name = "avahi${lib.optionalString networkd "-with-resolved"}";
   meta.maintainers = [ ];
 
   nodes =
diff --git a/nixos/tests/bird.nix b/nixos/tests/bird.nix
index 1f5037cc60e1..7607b0f094a9 100644
--- a/nixos/tests/bird.nix
+++ b/nixos/tests/bird.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   runTest,
   package,
 }:
@@ -101,7 +102,7 @@ let
 in
 {
   twoNodeOSPF = runTest {
-    name = "bird-twoNodeOSPF";
+    name = "bird${lib.versions.major package.version}-twoNodeOSPF";
 
     nodes.host1 = makeBirdHost "1";
     nodes.host2 = makeBirdHost "2";
diff --git a/nixos/tests/clickhouse/base.nix b/nixos/tests/clickhouse/base.nix
index 440492fdc987..833c7765062f 100644
--- a/nixos/tests/clickhouse/base.nix
+++ b/nixos/tests/clickhouse/base.nix
@@ -1,6 +1,6 @@
 { pkgs, package, ... }:
 {
-  name = "clickhouse";
+  name = "clickhouse-${package.version}";
   meta.maintainers = with pkgs.lib.maintainers; [
     jpds
     thevar1able
diff --git a/nixos/tests/clickhouse/kafka.nix b/nixos/tests/clickhouse/kafka.nix
index 71f0df3c0530..51d9208215a2 100644
--- a/nixos/tests/clickhouse/kafka.nix
+++ b/nixos/tests/clickhouse/kafka.nix
@@ -27,7 +27,7 @@ let
   kafkaNamedCollection = pkgs.writeText "kafka.xml" kafkaNamedCollectionConfig;
 in
 {
-  name = "clickhouse-kafka";
+  name = "clickhouse-${package.version}-kafka";
   meta.maintainers = with pkgs.lib.maintainers; [
     jpds
     thevar1able
diff --git a/nixos/tests/clickhouse/keeper.nix b/nixos/tests/clickhouse/keeper.nix
index 49e9472e1375..72ff20c8cc4d 100644
--- a/nixos/tests/clickhouse/keeper.nix
+++ b/nixos/tests/clickhouse/keeper.nix
@@ -5,7 +5,7 @@
   ...
 }:
 rec {
-  name = "clickhouse-keeper";
+  name = "clickhouse-${package.version}-keeper";
   meta.maintainers = with pkgs.lib.maintainers; [
     jpds
     thevar1able
diff --git a/nixos/tests/clickhouse/s3.nix b/nixos/tests/clickhouse/s3.nix
index 12fa41788b6e..a6af2573be52 100644
--- a/nixos/tests/clickhouse/s3.nix
+++ b/nixos/tests/clickhouse/s3.nix
@@ -40,7 +40,7 @@ let
   '';
 in
 {
-  name = "clickhouse-s3";
+  name = "clickhouse-${package.version}-s3";
   meta.maintainers = with pkgs.lib.maintainers; [
     jpds
     thevar1able
diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index 1dd40801dfaa..ee8bf828038c 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -23,7 +23,7 @@ let
   };
 in
 {
-  name = "discourse";
+  name = "discourse-${package.version}";
   meta.maintainers = with lib.maintainers; [ talyz ];
 
   nodes.discourse =
diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 1dc3f5a53843..d929f647fee9 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -30,7 +30,7 @@ let
     }:
 
     {
-      name = "forgejo-${type}";
+      name = "forgejo-${forgejoPackage.version}-${type}";
       meta.maintainers = lib.teams.forgejo.members;
 
       nodes = {
diff --git a/nixos/tests/fsck.nix b/nixos/tests/fsck.nix
index 52ca33093146..35d63b7985a9 100644
--- a/nixos/tests/fsck.nix
+++ b/nixos/tests/fsck.nix
@@ -1,7 +1,7 @@
-{ systemdStage1, ... }:
+{ lib, systemdStage1, ... }:
 
 {
-  name = "fsck";
+  name = "fsck" + lib.optionalString systemdStage1 "-systemd-stage-1";
 
   nodes.machine = {
     virtualisation.emptyDiskImages = [ 1 ];
diff --git a/nixos/tests/garage/basic.nix b/nixos/tests/garage/basic.nix
index 5c0d1794a12f..67b52c9a8c4a 100644
--- a/nixos/tests/garage/basic.nix
+++ b/nixos/tests/garage/basic.nix
@@ -6,7 +6,7 @@
   ...
 }:
 {
-  name = "garage-basic";
+  name = "garage-${package.version}-basic";
 
   nodes = {
     single_node = mkNode {
diff --git a/nixos/tests/garage/with-3node-replication.nix b/nixos/tests/garage/with-3node-replication.nix
index 884ef780a4d5..5abdc4b412fc 100644
--- a/nixos/tests/garage/with-3node-replication.nix
+++ b/nixos/tests/garage/with-3node-replication.nix
@@ -18,7 +18,7 @@ let
       };
 in
 {
-  name = "garage-3node-replication";
+  name = "garage-${package.version}-3node-replication";
 
   nodes = {
     node1 = mkNode {
diff --git a/nixos/tests/hadoop/hadoop.nix b/nixos/tests/hadoop/hadoop.nix
index 165faf97a0bc..8910475952e5 100644
--- a/nixos/tests/hadoop/hadoop.nix
+++ b/nixos/tests/hadoop/hadoop.nix
@@ -4,7 +4,7 @@
 import ../make-test-python.nix (
   { package, ... }:
   {
-    name = "hadoop-combined";
+    name = "hadoop-${package.version}-combined";
 
     nodes =
       let
diff --git a/nixos/tests/hadoop/hbase.nix b/nixos/tests/hadoop/hbase.nix
index a69decda085a..1107843b7215 100644
--- a/nixos/tests/hadoop/hbase.nix
+++ b/nixos/tests/hadoop/hbase.nix
@@ -8,7 +8,7 @@ import ../make-test-python.nix (
   }:
   with pkgs.lib;
   {
-    name = "hadoop-hbase";
+    name = "hadoop-${package.version}-hbase";
 
     nodes =
       let
diff --git a/nixos/tests/hadoop/hdfs.nix b/nixos/tests/hadoop/hdfs.nix
index 15ed56c9ebae..cb51afa42a53 100644
--- a/nixos/tests/hadoop/hdfs.nix
+++ b/nixos/tests/hadoop/hdfs.nix
@@ -2,7 +2,7 @@
 import ../make-test-python.nix (
   { package, lib, ... }:
   {
-    name = "hadoop-hdfs";
+    name = "hadoop-${package.version}-hdfs";
 
     nodes =
       let
diff --git a/nixos/tests/hadoop/yarn.nix b/nixos/tests/hadoop/yarn.nix
index 3c3db2d52a95..3aa5e226b2eb 100644
--- a/nixos/tests/hadoop/yarn.nix
+++ b/nixos/tests/hadoop/yarn.nix
@@ -2,7 +2,7 @@
 import ../make-test-python.nix (
   { package, ... }:
   {
-    name = "hadoop-yarn";
+    name = "hadoop-${package.version}-yarn";
 
     nodes = {
       resourcemanager =
diff --git a/nixos/tests/hbase.nix b/nixos/tests/hbase.nix
index 25af5e495a4a..337564153b73 100644
--- a/nixos/tests/hbase.nix
+++ b/nixos/tests/hbase.nix
@@ -1,6 +1,11 @@
-{ getPackage, lib, ... }:
 {
-  name = "hbase-standalone";
+  pkgs,
+  getPackage,
+  lib,
+  ...
+}:
+{
+  name = "hbase-${(getPackage pkgs).version}-standalone";
 
   meta = with lib.maintainers; {
     maintainers = [ illustris ];
diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index 53daec48d6c0..675a6a633dce 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -10,7 +10,7 @@
 with import ../lib/testing-python.nix { inherit system pkgs; };
 
 makeTest {
-  name = "hibernate";
+  name = "hibernate" + pkgs.lib.optionalString systemdStage1 "-systemd-stage-1";
 
   nodes = {
     machine =
diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
index 863c2941a840..7a9b67342e79 100644
--- a/nixos/tests/mongodb.nix
+++ b/nixos/tests/mongodb.nix
@@ -1,5 +1,10 @@
 # This test starts mongodb and runs a query using mongo shell
-{ config, lib, ... }:
+{
+  testName,
+  config,
+  lib,
+  ...
+}:
 let
   # required for test execution on darwin
   pkgs = config.node.pkgs;
@@ -10,7 +15,7 @@ let
   mongoshExe = lib.getExe pkgs.mongosh;
 in
 {
-  name = "mongodb";
+  name = testName;
   meta.maintainers = with pkgs.lib.maintainers; [
     phile314
     niklaskorz
diff --git a/nixos/tests/ncps.nix b/nixos/tests/ncps.nix
index 87b1c33424b8..6b0f56514148 100644
--- a/nixos/tests/ncps.nix
+++ b/nixos/tests/ncps.nix
@@ -1,11 +1,12 @@
 {
+  testName,
   lib,
   pkgs,
   ...
 }:
 
 {
-  name = "ncps";
+  name = testName;
   meta = with lib.maintainers; {
     maintainers = [
       aciceri
diff --git a/nixos/tests/nfs/simple.nix b/nixos/tests/nfs/simple.nix
index eebcb36cc0a5..fdf9c91db10c 100644
--- a/nixos/tests/nfs/simple.nix
+++ b/nixos/tests/nfs/simple.nix
@@ -24,7 +24,7 @@ import ../make-test-python.nix (
   in
 
   {
-    name = "nfs";
+    name = "nfsv${toString version}-simple";
     meta = {
       maintainers = [ ];
     };
diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index ae872a205a0e..7f93ed3bfefa 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -1,4 +1,4 @@
-{ hostPkgs, ... }:
+{ hostPkgs, lib, ... }:
 {
   name = "nixos-rebuild-target-host";
 
diff --git a/nixos/tests/odoo/single-process.nix b/nixos/tests/odoo/single-process.nix
index 7658ae7a7b32..71e9308dd9f1 100644
--- a/nixos/tests/odoo/single-process.nix
+++ b/nixos/tests/odoo/single-process.nix
@@ -4,7 +4,7 @@
   ...
 }:
 {
-  name = "odoo-single-process";
+  name = "odoo-single-process-${package.version}";
   meta.maintainers = with lib.maintainers; [
     mkg20001
     xanderio
diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
index 2cf12cfa807b..f7faf5413c60 100644
--- a/nixos/tests/printing.nix
+++ b/nixos/tests/printing.nix
@@ -1,6 +1,7 @@
 # Test printing via CUPS.
 {
   pkgs,
+  testName,
   socket ? true, # whether to use socket activation
   listenTcp ? true, # whether to open port 631 on client
   ...
@@ -11,7 +12,7 @@ let
 in
 
 {
-  name = "printing";
+  name = testName;
   meta = {
     maintainers = [ ];
   };
diff --git a/nixos/tests/qgis.nix b/nixos/tests/qgis.nix
index 2f9d533f6d71..bc6866b00326 100644
--- a/nixos/tests/qgis.nix
+++ b/nixos/tests/qgis.nix
@@ -13,7 +13,7 @@ import ./make-test-python.nix (
     };
   in
   {
-    name = "qgis";
+    name = "qgis-${package.version}";
     meta = {
       maintainers = lib.teams.geospatial.members;
     };
diff --git a/nixos/tests/varnish.nix b/nixos/tests/varnish.nix
index a234765aed63..0ad37cf4e5b6 100644
--- a/nixos/tests/varnish.nix
+++ b/nixos/tests/varnish.nix
@@ -6,7 +6,7 @@ let
   stateDir = "/var/run/varnishd";
 in
 {
-  name = "varnish";
+  name = "varnish-${package.version}";
   meta = {
     maintainers = [ ];
   };
