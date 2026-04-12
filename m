From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dapl: migrate package and args to by-name
Date: Sun, 12 Apr 2026 01:35:46 +0000
Message-ID: <509148.patch.b5e22f1caf53@nixpkgs.nixlore.dev>
In-Reply-To: <509148@nixpkgs.nixlore.dev>
References: <509148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509148/commits/b5e22f1caf53fea2bcb23e827c02b8ec6a69411c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dapl/package.nix              | 87 +++++++++++++++++++
 .../interpreters/dzaima-apl/default.nix       | 81 -----------------
 pkgs/top-level/all-packages.nix               |  5 --
 3 files changed, 87 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/da/dapl/package.nix
 delete mode 100644 pkgs/development/interpreters/dzaima-apl/default.nix

diff --git a/pkgs/by-name/da/dapl/package.nix b/pkgs/by-name/da/dapl/package.nix
new file mode 100644
index 000000000000..db4dc12c1cf5
--- /dev/null
+++ b/pkgs/by-name/da/dapl/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchFromGitHub,
+  jre,
+  jdk ? jre,
+  makeWrapper,
+  buildNativeImage ? false,
+}:
+
+let
+  stdenv' = if buildNativeImage then stdenv else stdenvNoCC;
+  jdk' = if buildNativeImage then jdk else jre;
+in
+stdenv'.mkDerivation (finalAttrs: {
+  pname = "dapl" + lib.optionalString buildNativeImage "-native";
+  version = "0.2.0+date=2021-10-16";
+
+  src = fetchFromGitHub {
+    owner = "dzaima";
+    repo = "APL";
+    rev = "5eb0a4205e27afa6122096a25008474eec562dc0";
+    hash = "sha256-UdumMytqT909JRpNqzhYPuKPw644m/vRUsEbIVF2a7U=";
+  };
+
+  nativeBuildInputs = [
+    jdk'
+    makeWrapper
+  ];
+
+  dontConfigure = true;
+
+  postPatch = ''
+    patchShebangs --build ./build
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./build
+  ''
+  + lib.optionalString buildNativeImage ''
+    native-image --report-unsupported-elements-at-runtime \
+      -H:CLibraryPath=${lib.getLib jdk'}/lib -J-Dfile.encoding=UTF-8 \
+      -jar APL.jar dapl
+  ''
+  + ''
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+  ''
+  + (
+    if buildNativeImage then
+      ''
+        mv dapl $out/bin
+      ''
+    else
+      ''
+        mkdir -p $out/share/${finalAttrs.pname}
+        mv APL.jar $out/share/${finalAttrs.pname}/
+
+        makeWrapper "${lib.getBin jdk'}/bin/java" "$out/bin/dapl" \
+          --add-flags "-jar $out/share/${finalAttrs.pname}/APL.jar"
+      ''
+  )
+  + ''
+    ln -s $out/bin/dapl $out/bin/apl
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/dzaima/APL";
+    description =
+      "APL implementation in Java" + lib.optionalString buildNativeImage ", compiled as a native image";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    inherit (jdk'.meta) platforms;
+  };
+})
+# TODO: Processing app
+# TODO: minimalistic JDK
diff --git a/pkgs/development/interpreters/dzaima-apl/default.nix b/pkgs/development/interpreters/dzaima-apl/default.nix
deleted file mode 100644
index e174e7f6ceb7..000000000000
--- a/pkgs/development/interpreters/dzaima-apl/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  jdk,
-  makeWrapper,
-  buildNativeImage ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dapl" + lib.optionalString buildNativeImage "-native";
-  version = "0.2.0+date=2021-10-16";
-
-  src = fetchFromGitHub {
-    owner = "dzaima";
-    repo = "APL";
-    rev = "5eb0a4205e27afa6122096a25008474eec562dc0";
-    hash = "sha256-UdumMytqT909JRpNqzhYPuKPw644m/vRUsEbIVF2a7U=";
-  };
-
-  nativeBuildInputs = [
-    jdk
-    makeWrapper
-  ];
-
-  dontConfigure = true;
-
-  postPatch = ''
-    patchShebangs --build ./build
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    ./build
-  ''
-  + lib.optionalString buildNativeImage ''
-    native-image --report-unsupported-elements-at-runtime \
-      -H:CLibraryPath=${lib.getLib jdk}/lib -J-Dfile.encoding=UTF-8 \
-      -jar APL.jar dapl
-  ''
-  + ''
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-  ''
-  + (
-    if buildNativeImage then
-      ''
-        mv dapl $out/bin
-      ''
-    else
-      ''
-        mkdir -p $out/share/${pname}
-        mv APL.jar $out/share/${pname}/
-
-        makeWrapper "${lib.getBin jdk}/bin/java" "$out/bin/dapl" \
-          --add-flags "-jar $out/share/${pname}/APL.jar"
-      ''
-  )
-  + ''
-    ln -s $out/bin/dapl $out/bin/apl
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/dzaima/APL";
-    description =
-      "APL implementation in Java" + lib.optionalString buildNativeImage ", compiled as a native image";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    inherit (jdk.meta) platforms;
-  };
-}
-# TODO: Processing app
-# TODO: minimalistic JDK
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51d1f3b1a190..4f38e3b05ce4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1944,11 +1944,6 @@ with pkgs;
 
   gitlab-workhorse = callPackage ../by-name/gi/gitlab/gitlab-workhorse { };
 
-  dapl = callPackage ../development/interpreters/dzaima-apl {
-    buildNativeImage = false;
-    stdenv = stdenvNoCC;
-    jdk = jre;
-  };
   dapl-native = callPackage ../development/interpreters/dzaima-apl {
     buildNativeImage = true;
     jdk = graalvmPackages.graalvm-ce;
