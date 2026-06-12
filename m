From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] treewide: Override hasNoMaintainersButDependents to false when necessary
Date: Fri, 12 Jun 2026 23:05:39 +0000
Message-ID: <531180.patch.f0bdaf522342@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180/commits/f0bdaf5223424878e3701e63d25b047c005b01e2
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cocPlugins.nix        |  2 +
 pkgs/by-name/al/alephone/package.nix          |  1 +
 pkgs/by-name/bo/bossa-arduino/package.nix     |  3 +
 pkgs/by-name/co/cocoapods-beta/package.nix    |  9 ++-
 pkgs/by-name/gn/gnuplot_aquaterm/package.nix  |  9 ++-
 pkgs/by-name/gr/grub2_ieee1275/package.nix    | 16 ++++--
 pkgs/by-name/ki/kid3-kde/package.nix          | 14 +++--
 pkgs/by-name/li/libpressureaudio/package.nix  |  1 +
 pkgs/by-name/ml/mlflow-server/package.nix     |  3 +
 pkgs/by-name/rs/rsyslog-light/package.nix     | 57 ++++++++++---------
 .../so/sonar-scanner-cli-minimal/package.nix  | 39 +++++++------
 pkgs/data/misc/nixos-artwork/wallpapers.nix   |  1 +
 12 files changed, 93 insertions(+), 62 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index a461283f4899..09e40fbb26b2 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -57,6 +57,7 @@ lib.genAttrs cocPackages (
     inherit (cocPkg) pname version;
     meta = cocPkg.meta // {
       # TODO: Why?
+      hasNoMaintainersButDependents = false;
       requiresMaintainers = false;
     };
     src = "${cocPkg}/lib/node_modules/${cocPkg.pname}";
@@ -67,6 +68,7 @@ lib.genAttrs cocPackages (
     inherit (coc-nginx) pname version;
     meta = coc-nginx.meta // {
       # TODO: Why?
+      hasNoMaintainersButDependents = false;
       requiresMaintainers = false;
     };
     src = "${coc-nginx}/lib/node_modules/@yaegassy/coc-nginx";
diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index 875464b0b760..37e2723847c3 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -148,6 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
         meta =
           finalAttrs.finalPackage.meta
           // {
+            hasNoMaintainersButDependents = false;
             license = lib.licenses.free;
             mainProgram = "alephone";
             hydraPlatforms = [ ];
diff --git a/pkgs/by-name/bo/bossa-arduino/package.nix b/pkgs/by-name/bo/bossa-arduino/package.nix
index 635840270da9..a81ab1ff202a 100644
--- a/pkgs/by-name/bo/bossa-arduino/package.nix
+++ b/pkgs/by-name/bo/bossa-arduino/package.nix
@@ -10,4 +10,7 @@ bossa.overrideAttrs (attrs: rec {
     tag = version;
     sha256 = "sha256-sBJ6QMd7cTClDnGCeOU0FT6IczEjqqRxCD7kef5GuY8=";
   };
+  meta = attrs.meta // {
+    hasNoMaintainersButDependents = false;
+  };
 })
diff --git a/pkgs/by-name/co/cocoapods-beta/package.nix b/pkgs/by-name/co/cocoapods-beta/package.nix
index 0d7850267707..43822007d350 100644
--- a/pkgs/by-name/co/cocoapods-beta/package.nix
+++ b/pkgs/by-name/co/cocoapods-beta/package.nix
@@ -1,10 +1,13 @@
 {
   lib,
   cocoapods,
+  noMaintainersNorDependents,
 }:
 
 lib.lowPrio (
-  cocoapods.override {
-    beta = true;
-  }
+  noMaintainersNorDependents (
+    cocoapods.override {
+      beta = true;
+    }
+  )
 )
diff --git a/pkgs/by-name/gn/gnuplot_aquaterm/package.nix b/pkgs/by-name/gn/gnuplot_aquaterm/package.nix
index b98f0473a1f5..964956660914 100644
--- a/pkgs/by-name/gn/gnuplot_aquaterm/package.nix
+++ b/pkgs/by-name/gn/gnuplot_aquaterm/package.nix
@@ -1,7 +1,10 @@
 {
   gnuplot,
+  noMaintainersNorDependents,
 }:
 
-gnuplot.override {
-  aquaterm = true;
-}
+noMaintainersNorDependents (
+  gnuplot.override {
+    aquaterm = true;
+  }
+)
diff --git a/pkgs/by-name/gr/grub2_ieee1275/package.nix b/pkgs/by-name/gr/grub2_ieee1275/package.nix
index 19e5542b76e8..526839f05bf9 100644
--- a/pkgs/by-name/gr/grub2_ieee1275/package.nix
+++ b/pkgs/by-name/gr/grub2_ieee1275/package.nix
@@ -1,11 +1,17 @@
 {
   grub2,
+  noMaintainersNorDependents,
   ...
 }@args:
 
-grub2.override (
-  {
-    ieee1275Support = true;
-  }
-  // removeAttrs args [ "grub2" ]
+noMaintainersNorDependents (
+  grub2.override (
+    {
+      ieee1275Support = true;
+    }
+    // removeAttrs args [
+      "grub2"
+      "noMaintainersNorDependents"
+    ]
+  )
 )
diff --git a/pkgs/by-name/ki/kid3-kde/package.nix b/pkgs/by-name/ki/kid3-kde/package.nix
index 678278d251d2..e9cae9f1938b 100644
--- a/pkgs/by-name/ki/kid3-kde/package.nix
+++ b/pkgs/by-name/ki/kid3-kde/package.nix
@@ -1,9 +1,11 @@
 {
   kid3,
+  noMaintainersNorDependents,
 }:
-
-kid3.override {
-  withCLI = true;
-  withKDE = true;
-  withQt = false;
-}
+noMaintainersNorDependents (
+  kid3.override {
+    withCLI = true;
+    withKDE = true;
+    withQt = false;
+  }
+)
diff --git a/pkgs/by-name/li/libpressureaudio/package.nix b/pkgs/by-name/li/libpressureaudio/package.nix
index 70f021091ab1..e71dc9b9566f 100644
--- a/pkgs/by-name/li/libpressureaudio/package.nix
+++ b/pkgs/by-name/li/libpressureaudio/package.nix
@@ -91,5 +91,6 @@ stdenv.mkDerivation {
       You can simply override libpulse with this and most
       packages would just work.
     '';
+    hasNoMaintainersButDependents = false;
   };
 }
diff --git a/pkgs/by-name/ml/mlflow-server/package.nix b/pkgs/by-name/ml/mlflow-server/package.nix
index 5f9a71fdf047..859babb5241d 100644
--- a/pkgs/by-name/ml/mlflow-server/package.nix
+++ b/pkgs/by-name/ml/mlflow-server/package.nix
@@ -6,5 +6,8 @@ python3Packages.toPythonApplication (
       python3Packages.boto3
       python3Packages.mysqlclient
     ];
+    meta = old.meta // {
+      hasNoMaintainersButDependents = false;
+    };
   })
 )
diff --git a/pkgs/by-name/rs/rsyslog-light/package.nix b/pkgs/by-name/rs/rsyslog-light/package.nix
index 5f259f18f168..8dd8bf64ebae 100644
--- a/pkgs/by-name/rs/rsyslog-light/package.nix
+++ b/pkgs/by-name/rs/rsyslog-light/package.nix
@@ -1,31 +1,34 @@
 {
   rsyslog,
+  noMaintainersNorDependents,
 }:
 
-rsyslog.override {
-  withLibyaml = false;
-  withKrb5 = false;
-  withSystemd = false;
-  withJemalloc = false;
-  withMysql = false;
-  withPostgres = false;
-  withDbi = false;
-  withNetSnmp = false;
-  withUuid = false;
-  withCurl = false;
-  withGnutls = false;
-  withGcrypt = false;
-  withLognorm = false;
-  withMaxminddb = false;
-  withOpenssl = false;
-  withRelp = false;
-  withKsi = false;
-  withLogging = false;
-  withNet = false;
-  withHadoop = false;
-  withRdkafka = false;
-  withMongo = false;
-  withCzmq = false;
-  withRabbitmq = false;
-  withHiredis = false;
-}
+noMaintainersNorDependents (
+  rsyslog.override {
+    withLibyaml = false;
+    withKrb5 = false;
+    withSystemd = false;
+    withJemalloc = false;
+    withMysql = false;
+    withPostgres = false;
+    withDbi = false;
+    withNetSnmp = false;
+    withUuid = false;
+    withCurl = false;
+    withGnutls = false;
+    withGcrypt = false;
+    withLognorm = false;
+    withMaxminddb = false;
+    withOpenssl = false;
+    withRelp = false;
+    withKsi = false;
+    withLogging = false;
+    withNet = false;
+    withHadoop = false;
+    withRdkafka = false;
+    withMongo = false;
+    withCzmq = false;
+    withRabbitmq = false;
+    withHiredis = false;
+  }
+)
diff --git a/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix b/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
index 3066332879b9..0377a9774eae 100644
--- a/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
+++ b/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
@@ -3,23 +3,26 @@
   sonar-scanner-cli,
   jre_minimal,
   jdk_headless,
+  noMaintainersNorDependents,
 }:
 
-sonar-scanner-cli.override {
-  jre = jre_minimal.override {
-    jdk = jdk_headless;
-    modules = [
-      "java.base"
-      "java.desktop"
-      "java.logging"
-      "java.management"
-      "java.naming"
-      "java.net.http"
-      "java.sql"
-      "java.xml"
-      "jdk.crypto.ec"
-      "jdk.jdwp.agent"
-      "jdk.unsupported"
-    ];
-  };
-}
+noMaintainersNorDependents (
+  sonar-scanner-cli.override {
+    jre = jre_minimal.override {
+      jdk = jdk_headless;
+      modules = [
+        "java.base"
+        "java.desktop"
+        "java.logging"
+        "java.management"
+        "java.naming"
+        "java.net.http"
+        "java.sql"
+        "java.xml"
+        "jdk.crypto.ec"
+        "jdk.jdwp.agent"
+        "jdk.unsupported"
+      ];
+    };
+  }
+)
diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
index c5776185d116..96d8aa1d62a4 100644
--- a/pkgs/data/misc/nixos-artwork/wallpapers.nix
+++ b/pkgs/data/misc/nixos-artwork/wallpapers.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  noMaintainersNorDependents,
 }:
 
 let
