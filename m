From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aws-lc: various cleanups
Date: Fri, 16 Oct 2026 18:09:01 +0000
Message-ID: <574925.patch.c429b658e65c@nixpkgs.nixlore.dev>
In-Reply-To: <574925@nixpkgs.nixlore.dev>
References: <574925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574925/commits/c429b658e65c2d73658de62ee33b65d184239c7e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should not meaningfully change outputs for users of our aws-lc;
it's mostly internal cleanups of things we found a bit odd in order to
achieve better alignment with standard nixpkgs practices.
---
 pkgs/by-name/aw/aws-lc/package.nix | 61 +++++++++++++-----------------
 1 file changed, 26 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 3aefbade8655..fa6fd6a52b20 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -1,12 +1,11 @@
 {
   lib,
   stdenv,
-  cmakeMinimal,
   fetchFromGitHub,
+  cmake,
   ninja,
   rust-bindgen,
   testers,
-  aws-lc,
   nix-update-script,
   useSharedLibraries ? !stdenv.hostPlatform.isStatic,
   withRustBindings ? true,
@@ -18,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-lc";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2gsjaMgP8NcJVSdW2g4hGFySVfTfKJuSkjSrG8KTKWI=";
   };
 
@@ -29,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    cmakeMinimal
+    cmake
     ninja
   ]
   ++ lib.optionals withRustBindings [
@@ -38,20 +37,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" useSharedLibraries)
+    (lib.cmakeBool "DISABLE_GO" true)
+    (lib.cmakeBool "DISABLE_PERL" true)
     (lib.cmakeBool "GENERATE_RUST_BINDINGS" withRustBindings)
-    "-GNinja"
-    "-DDISABLE_GO=ON"
-    "-DDISABLE_PERL=ON"
-    "-DBUILD_TESTING=ON"
+  ]
+  ++ lib.optionals stdenv.cc.isGNU [
+    # Needed with gcc but breaks with clang
+    (lib.cmakeFeature "CMAKE_C_FLAGS" "-Wno-error=stringop-overflow")
   ];
 
   doCheck = true;
-
-  checkPhase = ''
-    runHook preCheck
-    ninja run_minimal_tests
-    runHook postCheck
-  '';
+  checkTarget = "run_minimal_tests";
 
   postInstall = ''
     moveToOutput lib/crypto/cmake "$dev"
@@ -61,13 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput share/rust "$dev"
   '';
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isGNU [
-      # Needed with GCC 12 but breaks on darwin (with clang)
-      "-Wno-error=stringop-overflow"
-    ]
-  );
-
   # AWS-LC's generated *-targets.cmake files hardcode _IMPORT_PREFIX to $out
   # and set INTERFACE_INCLUDE_DIRECTORIES to "$out/include", but headers live
   # in $dev/include under multi-output splitting. Clear the broken claim so
@@ -87,17 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       version = testers.testVersion {
-        package = aws-lc;
+        package = finalAttrs.finalPackage;
         command = "bssl version";
       };
-      pkg-config = testers.hasPkgConfigModules {
-        package = aws-lc;
-        moduleNames = [
-          "libcrypto"
-          "libssl"
-          "openssl"
-        ];
-      };
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
     updateScript = nix-update-script { };
   };
@@ -105,12 +87,21 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "General-purpose cryptographic library maintained by the AWS Cryptography team for AWS and their customers";
     homepage = "https://github.com/aws/aws-lc";
-    license = [
-      lib.licenses.asl20 # or
-      lib.licenses.isc
-    ];
+    changelog = "https://github.com/aws/aws-lc/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        isc
+      ];
+    mainProgram = "bssl";
     maintainers = [ lib.maintainers.theoparis ];
+    pkgConfigModules = [
+      "aws-lc"
+      "libcrypto"
+      "libssl"
+      "openssl"
+    ];
     platforms = lib.platforms.unix;
-    mainProgram = "bssl";
   };
 })
