From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.afdko: Disable failing tests on powerpc64-linux
Date: Sun, 09 Aug 2026 15:33:17 +0000
Message-ID: <550831.patch.4dbc9e4482fa@nixpkgs.nixlore.dev>
In-Reply-To: <550831@nixpkgs.nixlore.dev>
References: <550831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550831/commits/4dbc9e4482faf72df4eadc9537434190d900cadd
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/afdko/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index 1ba4f92f864e..50670ce6af0a 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -132,6 +132,13 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isi686) [
     "test_dump_option"
     "test_type1mm_inputs"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian) [
+    # https://github.com/adobe-type-tools/afdko/issues/1855
+    # Might happen on other big-endian archs as well, but this is the only one that I can confirm it on.
+    "test_parameter_offset_overflow_bug1017"
+    "test_spec[/build/source/tests/addfeatures_data/input/spec/9e-15.bad.fea]"
+    "test_feature_tags_bug691[GSUB]"
   ];
 
   passthru.tests = {
