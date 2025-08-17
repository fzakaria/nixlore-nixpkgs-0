From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: Fix `finalAttrs.doCheck` by explicitly setting doCheck to the conditional in mkDerivation
Date: Sun, 17 Aug 2025 20:24:56 +0000
Message-ID: <434550.patch.e5becbe45a93@nixpkgs.nixlore.dev>
In-Reply-To: <434550@nixpkgs.nixlore.dev>
References: <434550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434550/commits/e5becbe45a93e17004ace16065aaa6a76a851343
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`finalAttrs.doCheck` does not include the conditionals in `mkDerivation`
which disable `doCheck` on `!canExecute` cross.

This is better than changing all `finalAttrs.doCheck` to
`finalAttrs.finalPackage.doCheck` because it works without conditional
`outputs` and it addresses the comment in `mkDerivation` about not using
`doCheck = true`
---
 pkgs/applications/blockchains/bitcoin-knots/default.nix         | 2 +-
 pkgs/applications/blockchains/bitcoin/default.nix               | 2 +-
 pkgs/build-support/go/module.nix                                | 2 +-
 pkgs/by-name/fe/feedbackd-device-themes/package.nix             | 2 +-
 pkgs/by-name/gs/gsl-lite/package.nix                            | 2 +-
 pkgs/by-name/gz/gz-cmake/package.nix                            | 2 +-
 pkgs/by-name/in/iniparser/package.nix                           | 2 +-
 pkgs/by-name/li/libvncserver/package.nix                        | 2 +-
 pkgs/by-name/nl/nlopt/package.nix                               | 2 +-
 pkgs/by-name/so/sobjectizer/package.nix                         | 2 +-
 pkgs/by-name/tp/tpm2-pkcs11/package.nix                         | 2 +-
 pkgs/by-name/z3/z3/package.nix                                  | 2 +-
 .../cuda-modules/packages/cudnn-frontend/package.nix            | 2 +-
 pkgs/tools/system/nvtop/build-nvtop.nix                         | 2 +-
 14 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/blockchains/bitcoin-knots/default.nix b/pkgs/applications/blockchains/bitcoin-knots/default.nix
index 49e97d731593..03c8c8ba1f82 100644
--- a/pkgs/applications/blockchains/bitcoin-knots/default.nix
+++ b/pkgs/applications/blockchains/bitcoin-knots/default.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ python3 ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   checkFlags = [
     "LC_ALL=en_US.UTF-8"
diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
index 1c63e4293929..c78489205a76 100644
--- a/pkgs/applications/blockchains/bitcoin/default.nix
+++ b/pkgs/applications/blockchains/bitcoin/default.nix
@@ -172,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ python3 ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   checkFlags = [
     "LC_ALL=en_US.UTF-8"
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 5c9b7a84f8a3..9b19d5a25a43 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -359,7 +359,7 @@ lib.extendMkDerivation {
           ''
         );
 
-      doCheck = args.doCheck or true;
+      doCheck = args.doCheck or (stdenv.buildPlatform.canExecute stdenv.hostPlatform);
       checkPhase =
         args.checkPhase or ''
           runHook preCheck
diff --git a/pkgs/by-name/fe/feedbackd-device-themes/package.nix b/pkgs/by-name/fe/feedbackd-device-themes/package.nix
index 6b38b5795022..5542333dad93 100644
--- a/pkgs/by-name/fe/feedbackd-device-themes/package.nix
+++ b/pkgs/by-name/fe/feedbackd-device-themes/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "validate" (if finalAttrs.doCheck then "enabled" else "disabled"))
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   passthru = {
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/gs/gsl-lite/package.nix b/pkgs/by-name/gs/gsl-lite/package.nix
index 8a916de95881..3445d79d17b5 100644
--- a/pkgs/by-name/gs/gsl-lite/package.nix
+++ b/pkgs/by-name/gs/gsl-lite/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Building tests is broken on Darwin.
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
 
   meta = {
     description = "Single-file header-only version of ISO C++ GSL";
diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
index c5995dae8250..09afbf0851bb 100644
--- a/pkgs/by-name/gz/gz-cmake/package.nix
+++ b/pkgs/by-name/gz/gz-cmake/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ python3 ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   # Extract the version by matching the tag's prefix.
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/by-name/in/iniparser/package.nix b/pkgs/by-name/in/iniparser/package.nix
index d467ca283448..53e24461b300 100644
--- a/pkgs/by-name/in/iniparser/package.nix
+++ b/pkgs/by-name/in/iniparser/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
   ];
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   nativeCheckInputs = [
     ruby
     ctestCheckHook
diff --git a/pkgs/by-name/li/libvncserver/package.nix b/pkgs/by-name/li/libvncserver/package.nix
index 85e83d0b0460..f518c3731e0e 100644
--- a/pkgs/by-name/li/libvncserver/package.nix
+++ b/pkgs/by-name/li/libvncserver/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  doCheck = enableShared;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && enableShared;
 
   meta = with lib; {
     description = "VNC server library";
diff --git a/pkgs/by-name/nl/nlopt/package.nix b/pkgs/by-name/nl/nlopt/package.nix
index 5a78662322e8..8962187b46c6 100644
--- a/pkgs/by-name/nl/nlopt/package.nix
+++ b/pkgs/by-name/nl/nlopt/package.nix
@@ -130,7 +130,7 @@ clangStdenv.mkDerivation (finalAttrs: {
       --no-directory-urls
   '';
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   postFixup = ''
     substituteInPlace $out/lib/cmake/nlopt/NLoptLibraryDepends.cmake --replace-fail \
diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
index e46c47baafab..4bc4817b2fb9 100644
--- a/pkgs/by-name/so/sobjectizer/package.nix
+++ b/pkgs/by-name/so/sobjectizer/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # The tests require the shared library thanks to the patch.
-  doCheck = withShared;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && withShared;
 
   # Receive semi-automated updates.
   passthru.updateScript = pkgs.nix-update-script { };
diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
index 233f578d6596..d2b8cd2ad077 100644
--- a/pkgs/by-name/tp/tpm2-pkcs11/package.nix
+++ b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
@@ -158,7 +158,7 @@ chosenStdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   dontStrip = true;
   dontPatchELF = true;
 
diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 8dca36473ace..8f8649591b85 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "Z3_JAVA_JAR_INSTALLDIR" "${placeholder "java"}/share/java")
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   checkPhase = ''
     runHook preCheck
 
diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index b9e622b9f31e..42478dc98ebc 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -99,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     nlohmann_json
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   postInstall = optionalString finalAttrs.doCheck ''
     moveToOutput "bin/legacy_samples" "$legacy_samples"
diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
index 79721da656b4..81d5ce47cf93 100644
--- a/pkgs/tools/system/nvtop/build-nvtop.nix
+++ b/pkgs/tools/system/nvtop/build-nvtop.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     + (lib.optionalString nvidia "addDriverRunpath $out/bin/nvtop");
 
   # https://github.com/Syllo/nvtop/commit/33ec008e26a00227a666ccb11321e9971a50daf8
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
 
   passthru = {
     tests.version = testers.testVersion {
