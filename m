From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hbase: 2.5.11 -> 2.5.14, 2.6.2 -> 2.6.5, run on jdk21
Date: Sun, 07 Jun 2026 16:13:29 +0000
Message-ID: <529184.patch.9a9e3d3b74ee@nixpkgs.nixlore.dev>
In-Reply-To: <529184@nixpkgs.nixlore.dev>
References: <529184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529184/commits/9a9e3d3b74ee37fac2a8053f0e49fd701edda242
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run all packaged HBase releases (2.4 through 3.0) on JDK 21, verified by
nixosTests.hbase*. Upstream docs still recommend JDK 17, but 21 works for
every packaged version. JDK 23+ is unusable: HBase relies on Hadoop's
UserGroupInformation, which calls the removed Subject.getSubject(), so the
master fails to start with "UnsupportedOperationException: getSubject is not
supported".

The hbase-standalone module previously hardcoded JAVA_HOME to jre8 (for
UseConcMarkSweepGC, a GC option removed in JRE 15), which masked the JDK the
server actually ran under. It now uses the package's JDK (exposed via
passthru.jdk) so the service runs on the same JDK the tests exercise.

Set strictDeps = true on the builder, and add bash to buildInputs so
patchShebangs can rewrite the scripts' /usr/bin/env bash shebangs. Under
strictDeps the host PATH no longer carries stdenv bash, so they would
otherwise be left unpatched and the server fails at runtime with
"env: bash: No such file or directory".
---
 .../services/databases/hbase-standalone.nix   |  3 +--
 pkgs/servers/hbase/default.nix                | 25 +++++++++++++------
 2 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/databases/hbase-standalone.nix b/nixos/modules/services/databases/hbase-standalone.nix
index 1bd3fa392fec..a75812baa072 100644
--- a/nixos/modules/services/databases/hbase-standalone.nix
+++ b/nixos/modules/services/databases/hbase-standalone.nix
@@ -126,8 +126,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       environment = {
-        # JRE 15 removed option `UseConcMarkSweepGC` which is needed.
-        JAVA_HOME = "${pkgs.jre8}";
+        JAVA_HOME = cfg.package.jdk.home;
         HBASE_LOG_DIR = cfg.logDir;
       };
 
diff --git a/pkgs/servers/hbase/default.nix b/pkgs/servers/hbase/default.nix
index 8e494c049ca3..3b28ff3e4188 100644
--- a/pkgs/servers/hbase/default.nix
+++ b/pkgs/servers/hbase/default.nix
@@ -2,8 +2,9 @@
   lib,
   stdenv,
   fetchurl,
+  bash,
   makeWrapper,
-  jdk11_headless,
+  jdk21_headless,
   nixosTests,
 }:
 
@@ -12,19 +13,29 @@ let
     {
       version,
       hash,
-      jdk ? jdk11_headless,
+      # JDK 21 is the latest runtime supported by all currently packaged HBase
+      # releases (2.4 through 3.0). This is verified by nixosTests.hbase*, not by
+      # upstream docs (which still recommend JDK 17). JDK 23+ is unusable: HBase
+      # relies on Hadoop's UserGroupInformation, which calls the removed
+      # Subject.getSubject(), so the master fails to start with
+      # "UnsupportedOperationException: getSubject is not supported".
+      jdk ? jdk21_headless,
       tests,
     }:
     stdenv.mkDerivation rec {
       pname = "hbase";
       inherit version;
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       src = fetchurl {
         url = "mirror://apache/hbase/${version}/hbase-${version}-bin.tar.gz";
         inherit hash;
       };
 
       nativeBuildInputs = [ makeWrapper ];
+      buildInputs = [ bash ];
       installPhase = ''
         mkdir -p $out
         cp -R * $out
@@ -33,7 +44,7 @@ let
           --set-default HBASE_CONF_DIR "$out/conf/"
       '';
 
-      passthru = { inherit tests; };
+      passthru = { inherit tests jdk; };
 
       meta = {
         description = "Distributed, scalable, big data store";
@@ -51,13 +62,13 @@ in
     tests.standalone = nixosTests.hbase_2_4;
   };
   hbase_2_5 = common {
-    version = "2.5.11";
-    hash = "sha256-W3o8J+aY2bQoiu1Lr1n5EQWDVoS1OwWTNIUAU03a5Es=";
+    version = "2.5.14";
+    hash = "sha256-2ZwramW5welrYSGuGe7Z6lmpKdq43hld9X5k09THmjA=";
     tests.standalone = nixosTests.hbase_2_5;
   };
   hbase_2_6 = common {
-    version = "2.6.2";
-    hash = "sha256-X/mjmTAx9anh2U/Xlfuf+O4AO5BXDkdsY69tPddEpYM=";
+    version = "2.6.5";
+    hash = "sha256-+ap1ymg925QvM6UDKrc5dQn+Sou4UfUHgXamalgy/CE=";
     tests.standalone = nixosTests.hbase2;
   };
   hbase_3_0 = common {
