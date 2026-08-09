From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice-documentserver: 9.3.1 -> 10.0.0
Date: Sun, 09 Aug 2026 13:47:04 +0000
Message-ID: <550794.patch.ec43eecf1055@nixpkgs.nixlore.dev>
In-Reply-To: <550794@nixpkgs.nixlore.dev>
References: <550794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550794/commits/ec43eecf10558289f2c11ac177f79aa1c09cbc83
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in virtual machine, editing both a docx and an xlsx
---
 .../on/onlyoffice-documentserver/package.nix  | 42 +++++++++----
 .../on/onlyoffice-documentserver/x2t.nix      | 62 +++++++++----------
 2 files changed, 57 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index b2b889c966ef..4e0d10416ed5 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -19,27 +19,34 @@
 }:
 
 let
-  version = "9.3.1";
+  version = "10.0.0";
   x2t = callPackage ./x2t.nix { };
+  # https://github.com/ONLYOFFICE/DocumentServer/issues/3832
+  server-src-db-schemas = fetchFromGitHub {
+    owner = "ONLYOFFICE";
+    repo = "server";
+    rev = "47c0db08aa33af4174f719af26313e64910a8046";
+    hash = "sha256-MwsOxJTeErzjRKYeX44U69U8vWgH29xS/CalfBDvBhc=";
+  };
   server-src = fetchFromGitHub {
     owner = "ONLYOFFICE";
     repo = "server";
-    tag = "v9.3.1.1";
-    hash = "sha256-uN1L/4I7wrg0BqAAu3zdn8LqtdfJDAHnAMbCvzQnOvI=";
+    tag = "v9.4.1.22";
+    hash = "sha256-vRFMGV92FxtkdTNO7lasZhpghgYY/RH0xxmwRiXLqic=";
   };
   # This is required but not included in the submodules for some reason.
   # https://github.com/ONLYOFFICE/server/blob/34adaeeb4cc1e032a5cf188924880a25546dc67c/Makefile#L81-L83
   document-templates-src = fetchFromGitHub {
     owner = "ONLYOFFICE";
     repo = "document-templates";
-    tag = "v9.3.1.1";
-    hash = "sha256-+52+MK/8DARJrQRbIpN5nk3j3J9cy6Wd1FDMnCVZKRE=";
+    tag = "v10.0.0.176";
+    hash = "sha256-LGp8fCVmR2KDfDRC4k9TKmr8wCm/29vfctBrH5yiSQ8=";
   };
   document-formats-src = fetchFromGitHub {
     owner = "ONLYOFFICE";
     repo = "document-formats";
-    tag = "v9.3.1.1";
-    hash = "sha256-HpGhV+PGbQ5hHH6mPQTAdFpBT3nUni4VtDxTExJypAc=";
+    tag = "v10.0.0.176";
+    hash = "sha256-6cLHe/HYZYGnDrbyYGY6aERXzH74cbkmTcS3A4wzmtU=";
   };
   common = buildNpmPackage (finalAttrs: {
     name = "onlyoffice-server-Common";
@@ -65,7 +72,7 @@ let
     buildInputs = [
       vips.dev
     ];
-    npmDepsHash = "sha256-eD7hyeIcSL0nLcmBE5+gDJcjT+LdUaqIZ+g5sPcn8HQ=";
+    npmDepsHash = "sha256-xpissa3UVBdQcFcRmW33lV+NSihKuNMDvEk3JAVijhc=";
     npmFlags = [ "--loglevel=verbose" ];
     dontNpmBuild = true;
     postInstall = ''
@@ -73,6 +80,10 @@ let
       # because common/sources/notificationService.js has a circular dependency
       # back on DocService
       cp -r ${common}/lib/node_modules/common $out/lib/node_modules/Common
+      # it would be neater if this were a 'ln -s', but this is not possible
+      # because fileconverter/sources/sources/converter.js has a circular dependency
+      # back on DocService
+      cp -r ${fileconverter}/lib/node_modules/fileconverter $out/lib/node_modules/FileConverter
       ln -s $out/lib/node_modules/coauthoring $out/lib/node_modules/DocService
     '';
   });
@@ -88,7 +99,10 @@ let
 
     postInstall = ''
       ln -s ${common}/lib/node_modules/common $out/lib/node_modules/Common
-      ln -s ${docservice}/lib/node_modules/coauthoring $out/lib/node_modules/DocService
+      # it would be neater if this were a 'ln -s', but this is not possible
+      # because cuauthoring in docservice has a circular dependency
+      # back on FileConverter
+      #cp -r $docservice/lib/node_modules/coauthoring $out/lib/node_modules/DocService
     '';
   });
 
@@ -147,13 +161,13 @@ let
   # var/www/onlyoffice/documentserver/server/DocService/docservice
   onlyoffice-documentserver = stdenv.mkDerivation {
     pname = "onlyoffice-documentserver";
-    version = "9.3.1";
+    inherit version;
 
     src = fetchFromGitHub {
       owner = "ONLYOFFICE";
       repo = "document-server-package";
-      tag = "v9.3.1.11";
-      hash = "sha256-AUXOiI6yRjbkSyCFbqMchGba5wiwQOVl1ciFXuWUOd4=";
+      tag = "v10.0.0.176";
+      hash = "sha256-SGiFeh9L9y/6TVAWeWqFxQl7RuSkUi0ecABkNcD21Vw=";
     };
 
     buildPhase = ''
@@ -169,7 +183,7 @@ let
       cp ${server-src}/Common/config/log4js/production.json $out/etc/onlyoffice/documentserver/log4js
 
       mkdir -p $out/var/www/onlyoffice/documentserver-example
-      cp -r common/documentserver-example/welcome $out/var/www/onlyoffice/documentserver-example
+      cp -r ${server-src}/branding/welcome $out/var/www/onlyoffice/documentserver-example
 
       mkdir -p $out/var/www/onlyoffice/documentserver
 
@@ -193,6 +207,8 @@ let
       echo "[]" > $out/var/www/onlyoffice/documentserver/sdkjs-plugins/plugin-list-default.json
 
       mkdir -p $out/var/www/onlyoffice/documentserver/server/schema
+      ls ${server-src-db-schemas}/schema
+      cp -r ${server-src-db-schemas}/schema/*sql $out/var/www/onlyoffice/documentserver/server/schema
       cp -r ${server-src}/schema/* $out/var/www/onlyoffice/documentserver/server/schema
 
       ln -s ${document-templates-src} $out/var/www/onlyoffice/documentserver/document-templates
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix b/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
index 8f30d4b87cae..52f753a3566b 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
@@ -3,7 +3,6 @@
   automake,
   boost,
   buildNpmPackage,
-  closurecompiler,
   fetchFromGitHub,
   glibc,
   harfbuzz,
@@ -13,7 +12,6 @@
   x265,
   libde265,
   icu,
-  jdk,
   lib,
   nodejs-slim,
   openssl,
@@ -78,8 +76,8 @@ let
   hyphen-src = fetchFromGitHub {
     owner = "hunspell";
     repo = "hyphen";
-    rev = "73dd2967c8e1e4f6d7334ee9e539a323d6e66cbd";
-    hash = "sha256-WIHpSkOwHkhMvEKxOlgf6gsPs9T3xkzguD8ONXARf1U=";
+    rev = "482d218738a5affdea467883eb01d5518312ae80";
+    hash = "sha256-8Wse68aMIv3IZ1SchsMLe0d7kHCBZdA5tvwZYcYLNjw=";
   };
   # see DocumentServer/core/Common/3dParty/md/fetch.py
   md4c-src = fetchFromGitHub {
@@ -128,15 +126,18 @@ let
   dontStrip = false;
 
   # x2t is not 'directly' versioned, so we version it after the version
-  # of documentserver it's pulled into as a submodule
-  version = "9.3.1";
-  core-rev = "7043b3609328e917a4791aec8f3e8fca3225120f";
+  # of documentserver it's pulled into as a submodule. Use the 3-segment
+  # version here, since that's how it's (currently) used in URLs
+  version = "10.0.0";
+  # core in DocumentServer 10.0.0 corresponds to
+  # v9.4.1.22 with b6d6d0f14c55f91c4274fb1057f190c3e2a92f0a
+  core-rev = "3250a848ee4ef20c2fb8c38dc86350ec579124b8";
   core = fetchFromGitHub {
     owner = "ONLYOFFICE";
     repo = "core";
     # rev that the 'core' submodule in documentserver points at
     rev = core-rev;
-    hash = "sha256-tCYc5R0dlEBoEaUo3DY6GCDJjoBZIaz8Syik0Z30s/s=";
+    hash = "sha256-rJYCcU9SEaKd1dfASAKJIlZfLHyjSoCpVQdz6UQHuW8=";
   };
   # mini implementation of https://github.com/kentcdodds/cross-env
   # because that was not trivial to package and we don't need most
@@ -157,16 +158,16 @@ let
 
     subprocess.run(cmd, env=env)
   '';
-  # rev that the 'web-apps' submodule in documentserver points at
-  web-apps-rev = "1c8ca9987876bada73c0bde21367da09c0e1ed83";
-  web-apps-hash = "sha256-1OniYHaf5kMVYJbEThkeuWfJPxaJoaYqiHaBTi/euAc=";
+  # tag that the 'web-apps' submodule in documentserver points at
+  web-apps-rev = "f4f1c88937717f9b41e2f8a864b8aeffa21e3a2a";
+  web-apps-hash = "sha256-cgjKj5FpgMCGbwdJlTU+uLkAuWx6D8Jtz3aZU/y0g6c=";
   web-apps-mobile = buildNpmPackage (finalAttrs: {
     name = "web-apps-mobile";
 
     src = fetchFromGitHub {
       owner = "ONLYOFFICE";
       repo = "web-apps";
-      rev = web-apps-rev;
+      tag = web-apps-rev;
       hash = web-apps-hash;
     };
 
@@ -239,7 +240,7 @@ let
       ./web-apps-no-mobile.patch
     ];
 
-    npmDepsHash = "sha256-Uen7gl6w/0A4MDk+7j+exkdwfCYqMSPJidad8AM60eQ=";
+    npmDepsHash = "sha256-n+qrL5yseBLKtszhoxNSeqsoGtxnhXJox/r+WRpy5ZY=";
 
     nativeBuildInputs = [
       autoconf
@@ -259,7 +260,7 @@ let
 
       echo "Merging and checking translation files"
       cd ../translation
-      chmod u+rwx ../apps/*/main/locale/*
+      chmod u+rwx ../apps/*/*/locale/*
       ${python3}/bin/python3 merge_and_check.py
       cd -
     '';
@@ -293,37 +294,30 @@ let
       runHook postInstall
     '';
   });
-  sdkjs = buildNpmPackage (finalAttrs: {
+  sdkjs = stdenv.mkDerivation (finalAttrs: {
     name = "onlyoffice-core-sdkjs";
     src = fetchFromGitHub {
       owner = "ONLYOFFICE";
       repo = "sdkjs";
       # rev that the 'sdkjs' submodule in documentserver points at
-      rev = "aa78926242b3da023255d9c7e9180e5a3294167b";
-      hash = "sha256-wZh4TH7+f1dr8sx2C3k3U8zRWLBxmKx8MocLBbPdhJA=";
+      rev = "3e19b57c8dfd43d876e4a9c1023d555632b61505";
+      hash = "sha256-8FplfddjD9BGrKa59bei+G0P2W4tWCTWF56HxRRIXeg=";
     };
     sourceRoot = "${finalAttrs.src.name}/build";
 
-    postPatch = ''
-      cp npm-shrinkwrap.json package-lock.json
-    '';
-
-    npmDepsHash = "sha256-C+qp5d4wYmlrEGjIeBsjRhpivy6wKBppJWbcj1z9fbM=";
-
-    dontNpmBuild = true;
-
     nativeBuildInputs = [
-      grunt-cli
-      jdk
+      python3
     ];
 
-    postBuild = ''
-      chmod u+w ..
+    buildPhase = ''
+      runHook preBuild
 
-      # the one from node_modules seems a weird hybrid between dynamic and static linking
-      cp ${closurecompiler}/bin/closure-compiler node_modules/google-closure-compiler-linux/compiler
+      chmod -R u+w ..
+      mkdir ../deploy
 
-      grunt
+      python3 build.py
+
+      runHook postBuild
     '';
 
     installPhase = ''
@@ -338,7 +332,7 @@ let
   dictionaries = fetchFromGitHub {
     owner = "ONLYOFFICE";
     repo = "dictionaries";
-    rev = "d3223bbb777883db66ac3cd249f71c6ebdc992c7";
+    rev = "v9.3.0.36";
     hash = "sha256-7hvztNYnYjyOl3ynGP0vqtx9jLPp09XVDNIow1RYuWM=";
   };
   buildCoreComponent =
@@ -928,7 +922,7 @@ let
   core-fonts = fetchFromGitHub {
     owner = "ONLYOFFICE";
     repo = "core-fonts";
-    rev = "7030c6681fb5bbed560675cb42422f91df15d5c9";
+    tag = "v9.3.0.36";
     hash = "sha256-yNUDyIJ09Ejbyt/kMrOpDbT15QTDOe7GTQChRU5+QY4=";
   };
   allfonts = runCommand "allfonts" { } ''
