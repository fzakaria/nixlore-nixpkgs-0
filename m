From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] graylog-6_3: init at 6.3.10
Date: Sat, 14 Mar 2026 16:47:05 +0000
Message-ID: <499866.patch.09c46eb4a36f@nixpkgs.nixlore.dev>
In-Reply-To: <499866@nixpkgs.nixlore.dev>
References: <499866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499866/commits/09c46eb4a36f68643be5896a302f3f99f4d5c523
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/graylog.nix |  8 ++++----
 nixos/tests/graylog.nix                    | 13 +++++++++++--
 pkgs/tools/misc/graylog/6.0.nix            |  5 ++++-
 pkgs/tools/misc/graylog/6.1.nix            |  5 ++++-
 pkgs/tools/misc/graylog/6.3.nix            | 13 +++++++++++++
 pkgs/top-level/all-packages.nix            | 11 ++++++++---
 6 files changed, 44 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/tools/misc/graylog/6.3.nix

diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
index 299fb8b07168..c550d3a11845 100644
--- a/nixos/modules/services/logging/graylog.nix
+++ b/nixos/modules/services/logging/graylog.nix
@@ -38,9 +38,7 @@ in
 
       enable = lib.mkEnableOption "Graylog, a log management solution";
 
-      package = lib.mkPackageOption pkgs "graylog" {
-        example = "graylog-6_0";
-      };
+      package = lib.mkPackageOption pkgs "graylog" { example = "graylog-6_3"; };
 
       user = lib.mkOption {
         type = lib.types.str;
@@ -137,7 +135,9 @@ in
       let
         mkThrow = ver: throw "graylog-${ver} was removed, please upgrade your graylog version.";
         base =
-          if lib.versionAtLeast config.system.stateVersion "25.05" then
+          if lib.versionAtLeast config.system.stateVersion "25.11" then
+            pkgs.graylog-6_3
+          else if lib.versionAtLeast config.system.stateVersion "25.05" then
             pkgs.graylog-6_0
           else if lib.versionAtLeast config.system.stateVersion "23.05" then
             mkThrow "5_1"
diff --git a/nixos/tests/graylog.nix b/nixos/tests/graylog.nix
index 32c419378713..94bb0301b8dc 100644
--- a/nixos/tests/graylog.nix
+++ b/nixos/tests/graylog.nix
@@ -1,7 +1,11 @@
+# Run this test with NIXPKGS_ALLOW_UNFREE=1
 { pkgs, lib, ... }:
 {
   name = "graylog";
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [
+    bbenno
+    robertjakub
+  ];
 
   nodes.machine =
     { pkgs, ... }:
@@ -10,6 +14,9 @@
       virtualisation.diskSize = 1024 * 6;
 
       services.mongodb.enable = true;
+      # use Community Edition to speedup tests.
+      services.mongodb.package = pkgs.mongodb-ce;
+
       services.elasticsearch.enable = true;
       services.elasticsearch.extraConf = ''
         network.publish_host: 127.0.0.1
@@ -127,12 +134,14 @@
 
       machine.succeed(
           'test "$(curl -X GET '
-          + "-sSfL 'http://127.0.0.1:9000/api/search/universal/relative?query=*' "
+          + "-sSfL 'http://127.0.0.1:9000/api/search/universal/relative?query=*&range=300&fields=*' "
           + f"-u {session}:session "
           + "-H 'Accept: application/json' "
           + "-H 'Content-Type: application/json' "
           + "-H 'x-requested-by: cli'"
           + ' | jq \'.total_results\' | xargs echo)" = "1"'
       )
+
+      machine.shutdown()
     '';
 }
diff --git a/pkgs/tools/misc/graylog/6.0.nix b/pkgs/tools/misc/graylog/6.0.nix
index e7c1499c1167..986bf50b5319 100644
--- a/pkgs/tools/misc/graylog/6.0.nix
+++ b/pkgs/tools/misc/graylog/6.0.nix
@@ -5,6 +5,9 @@ in
 buildGraylog {
   version = "6.0.14";
   hash = "sha256-PH3xAO4bb5SvcqZoRoQeRaIBZdGfoRd3Kcnr603hYaI=";
-  maintainers = with lib.maintainers; [ bbenno ];
+  maintainers = with lib.maintainers; [
+    bbenno
+    robertjakub
+  ];
   license = lib.licenses.sspl;
 }
diff --git a/pkgs/tools/misc/graylog/6.1.nix b/pkgs/tools/misc/graylog/6.1.nix
index 18384af3f714..7a7d688baff6 100644
--- a/pkgs/tools/misc/graylog/6.1.nix
+++ b/pkgs/tools/misc/graylog/6.1.nix
@@ -5,6 +5,9 @@ in
 buildGraylog {
   version = "6.1.8";
   hash = "sha256-omyV4BSY9SWDFyLcQCr0+LcjRecw9C1HtvsnCJrZX1U=";
-  maintainers = with lib.maintainers; [ bbenno ];
+  maintainers = with lib.maintainers; [
+    bbenno
+    robertjakub
+  ];
   license = lib.licenses.sspl;
 }
diff --git a/pkgs/tools/misc/graylog/6.3.nix b/pkgs/tools/misc/graylog/6.3.nix
new file mode 100644
index 000000000000..2eb44e412a20
--- /dev/null
+++ b/pkgs/tools/misc/graylog/6.3.nix
@@ -0,0 +1,13 @@
+{ callPackage, lib, ... }:
+let
+  buildGraylog = callPackage ./graylog.nix { };
+in
+buildGraylog {
+  version = "6.3.10";
+  hash = "sha256-uHGlHOL8+6qFn2sSlzzp2Vl3lmCc7bpQD4eHDg6zmK0=";
+  maintainers = with lib.maintainers; [
+    bbenno
+    robertjakub
+  ];
+  license = lib.licenses.sspl;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7150056b116f..115423d7f68f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2506,17 +2506,22 @@ with pkgs;
 
   grails = callPackage ../development/web/grails { jdk = null; };
 
-  graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
-
   inherit
     ({
+      graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
       graylog-6_1 = callPackage ../tools/misc/graylog/6.1.nix { };
+      graylog-6_3 = callPackage ../tools/misc/graylog/6.3.nix { };
     })
+    graylog-6_0
     graylog-6_1
+    graylog-6_3
     ;
 
+  graylog = graylog-6_3;
+
+  # If this is updated, the graylogPackage should also be updated to match the default graylog version.
   graylogPlugins = recurseIntoAttrs (
-    callPackage ../tools/misc/graylog/plugins.nix { graylogPackage = graylog-6_0; }
+    callPackage ../tools/misc/graylog/plugins.nix { graylogPackage = graylog-6_3; }
   );
 
   graphviz = callPackage ../tools/graphics/graphviz { };
