From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxmp: Apply patch for issue on big-endian, disable some tests on big-endian
Date: Wed, 04 Nov 2026 21:32:26 +0000
Message-ID: <583328.patch.5e87efc71924@nixpkgs.nixlore.dev>
In-Reply-To: <583328@nixpkgs.nixlore.dev>
References: <583328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583328/commits/5e87efc71924687437393f56701498b36898cfa5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did afew bug reports to upstream after hitting test failures on powerpc64, and submitted a fix for one of them to upstream.

This applies the patch for a file parsing issue on big-endian, and disables some tests that still fail on big-endian (all failures are now upstream-reported).
---
 pkgs/by-name/li/libxmp/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/by-name/li/libxmp/package.nix b/pkgs/by-name/li/libxmp/package.nix
index fc28696d4937..b33e2a8ace8f 100644
--- a/pkgs/by-name/li/libxmp/package.nix
+++ b/pkgs/by-name/li/libxmp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   docutils,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   nix-update-script,
@@ -19,6 +20,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wkqOb79jKu72buZIc6vEIN8XHnJuejcnsgXTqMnNTjg=";
   };
 
+  patches = [
+    # https://github.com/libxmp/libxmp/pull/1039
+    (fetchpatch {
+      name = "0001-libxmp-IT-Fix-ChibiTracker-OpenMPT-detection-on-big-endian.patch";
+      url = "https://github.com/libxmp/libxmp/commit/5c63c2f7809dc6f17342df738a3dde5ca65221c9.patch";
+      hash = "sha256-AesBZlZP7Pcu1MWoVAEZCCcDEy5o/6Zn1D7NyTUjbeE=";
+    })
+  ];
+
+  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck (
+    lib.strings.concatMapStringsSep "\n" (test: ''
+      echo "Disabling test: ${test}"
+      sed -i test-dev/all_tests.txt -e '/${test}/d'
+    '') finalAttrs.disabledTests
+  );
+
   outputs = [
     "out"
     "dev"
@@ -39,6 +56,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isBigEndian [
+    # Test failures on ppc64, dug into them abit & created upstream issues:
+    # https://github.com/libxmp/libxmp/issues/1036
+    "test_loader_med4_decvol"
+
+    # https://github.com/libxmp/libxmp/issues/1037
+    "test_loader_titanics"
+
+    # https://github.com/libxmp/libxmp/issues/1038
+    "test_api_smix_load_sample"
+  ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
