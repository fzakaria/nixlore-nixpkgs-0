From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_validator-nu:_23.4.11-unstable-2023-12-18_=E2=86=92?= =?utf-8?q?_25.12.12?=
Date: Thu, 25 Dec 2025 03:57:40 +0000
Message-ID: <473999.patch.f58602e54f25@nixpkgs.nixlore.dev>
In-Reply-To: <473999@nixpkgs.nixlore.dev>
References: <473999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473999/commits/f58602e54f25e2f2febb53d0054fdc32a76e8476
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/va/validator-nu/package.nix | 38 +++++++++++++++++-------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/va/validator-nu/package.nix b/pkgs/by-name/va/validator-nu/package.nix
index 45450844e09d..bf7074c64c38 100644
--- a/pkgs/by-name/va/validator-nu/package.nix
+++ b/pkgs/by-name/va/validator-nu/package.nix
@@ -1,9 +1,13 @@
 {
+  ant,
+  cacert,
   fetchFromGitHub,
   git,
+  installShellFiles,
   jdk_headless,
   jre_headless,
   makeWrapper,
+  pandoc,
   python3,
   stdenvNoCC,
   lib,
@@ -12,14 +16,13 @@
 
 let
   pname = "validator-nu";
-  version = "23.4.11-unstable-2023-12-18";
+  version = "25.12.12";
 
   src = fetchFromGitHub {
     owner = "validator";
     repo = "validator";
-    rev = "c3a401feb6555affdc891337f5a40af238f9ac2d";
-    fetchSubmodules = true;
-    hash = "sha256-pcA3HXduzFKzoOHhor12qvzbGSSvo3k3Bpy2MvvQlCI=";
+    rev = "7ed7f67468f7f61975dcc78891ea462fce578828";
+    hash = "sha256-cdDmhRyXIdoNWhP4oqu7vRb5abuNXRqvt4P4Dzq48xY=";
   };
 
   deps = stdenvNoCC.mkDerivation {
@@ -27,23 +30,31 @@ let
     inherit version src;
 
     nativeBuildInputs = [
-      git
+      ant
+      cacert
       jdk_headless
       python3
-      python3.pkgs.certifi
     ];
 
+    postPatch = ''
+      substituteInPlace build/build.xml \
+        --replace-fail \
+        'src="https://html.spec.whatwg.org/"' \
+        'src="https://html.spec.whatwg.org/commit-snapshots/0aa021ab4f21a6550f1591a9cc98449aaea9eefa/"'
+    '';
+
     buildPhase = ''
       python checker.py dldeps
     '';
 
     installPhase = ''
-      mkdir "$out"
+      mkdir "$out" "$out/build"
       mv dependencies extras "$out"
+      mv build/html5spec "$out/build"
     '';
 
     outputHashMode = "recursive";
-    outputHash = "sha256-LPtxpUd7LAYZHJL7elgcZOTaTgHqeqquiB9hiuajA6c=";
+    outputHash = "sha256-8cMoLeOnKNqisezkVS2UeVW11gtkGmhvQWrbSVuqbb8=";
   };
 
 in
@@ -51,21 +62,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname version src;
 
   nativeBuildInputs = [
-    git
+    ant
+    installShellFiles
     jdk_headless
     makeWrapper
+    pandoc
     python3
   ];
 
   postPatch = ''
-    substituteInPlace build/build.py --replace-warn \
+    substituteInPlace build/build.py --replace-fail \
       'validatorVersion = "%s.%s.%s" % (year, month, day)' \
       'validatorVersion = "${finalAttrs.version}"'
   '';
 
   buildPhase = ''
     ln -s '${deps}/dependencies' '${deps}/extras' .
-    JAVA_HOME='${jdk_headless}' python checker.py build
+    ln -s '${deps}/build/html5spec' build/
+    JAVA_HOME='${jdk_headless}' python checker.py --offline build
+    make -C docs VNU_VERSION='${finalAttrs.version}' DATE='date -d @$(SOURCE_DATE_EPOCH)'
   '';
 
   installPhase = ''
@@ -73,6 +88,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     mkdir -p "$out/bin" "$out/share/java"
     mv build/dist/vnu.jar "$out/share/java/"
+    installManPage docs/*.1
     makeWrapper "${jre_headless}/bin/java" "$out/bin/vnu" \
       --add-flags "-jar '$out/share/java/vnu.jar'"
 
