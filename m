From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] liblsl: enable test suite
Date: Sun, 28 Jun 2026 07:14:05 +0000
Message-ID: <536218.patch.bc7051573ef3@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218/commits/bc7051573ef3d344219a8c5d6c6dce8a680548cf
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblsl/package.nix | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
index 8f9cbd804192..2fd94f892569 100644
--- a/pkgs/by-name/li/liblsl/package.nix
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -1,9 +1,11 @@
 {
   cmake,
   stdenv,
+  runCommand,
   lib,
   fetchFromGitHub,
   boost,
+  catch2_3,
   pugixml,
   nix-update-script,
 }:
@@ -26,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     pugixml
+    catch2_3
   ];
 
   cmakeFlags = [
@@ -33,10 +36,27 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LSL_FRAMEWORK" false)
     (lib.cmakeBool "LSL_BUNDLED_BOOST" false)
     (lib.cmakeBool "LSL_FETCH_PUGIXML" false)
+    (lib.cmakeBool "LSL_TESTS_PREFER_SYSTEM_CATCH2" true)
     (lib.cmakeBool "LSL_BUILD_STATIC" stdenv.targetPlatform.isStatic)
+    (lib.cmakeBool "LSL_TOOLS" true)
+    (lib.cmakeBool "LSL_UNITTESTS" true)
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      # TODO(@Pandapip1): currently fails, investigate why
+      # exported = runCommand "lsl_test_exported" {
+      #   nativeBuildInputs = [ finalAttrs.finalPackage ];
+      # } "lsl_test_exported && touch $out";
+      internal = runCommand "lsl_test_internal" {
+        nativeBuildInputs = [ finalAttrs.finalPackage ];
+      } "lsl_test_internal && touch $out";
+      runtime_config = runCommand "lsl_test_runtime_config" {
+        nativeBuildInputs = [ finalAttrs.finalPackage ];
+      } "lsl_test_runtime_config && touch $out";
+    };
+  };
 
   meta = {
     description = "C++ lsl library for multi-modal time-synched data transmission over the local network";
