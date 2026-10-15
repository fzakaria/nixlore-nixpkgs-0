From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abseil-cpp: move libs linking against gtest to their own output
Date: Thu, 15 Oct 2026 10:43:15 +0000
Message-ID: <574408.patch.e01a83ab7d82@nixpkgs.nixlore.dev>
In-Reply-To: <574408@nixpkgs.nixlore.dev>
References: <574408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574408/commits/e01a83ab7d82bb05c42c8f5c5490074190053347
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Devin
---
 pkgs/by-name/ab/abseil-cpp_202608/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ab/abseil-cpp_202608/package.nix b/pkgs/by-name/ab/abseil-cpp_202608/package.nix
index a260160ea6b5..891b8c557dc2 100644
--- a/pkgs/by-name/ab/abseil-cpp_202608/package.nix
+++ b/pkgs/by-name/ab/abseil-cpp_202608/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  fixDarwinDylibNames,
   gtest,
   static ? stdenv.hostPlatform.isStatic,
   cxxStandard ? null,
@@ -22,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "dev"
+    # Test helper libraries linking against GoogleTest
+    "testing"
   ];
 
   cmakeFlags = [
@@ -35,10 +38,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
 
   buildInputs = [ gtest ];
 
+  postInstall = ''
+    for lib in scoped_mock_log status_matchers; do
+      moveToOutput "lib/libabsl_$lib.*" "$testing"
+      substituteInPlace $out/lib/cmake/absl/abslTargets-*.cmake \
+        --replace-fail "$out/lib/libabsl_$lib." "$testing/lib/libabsl_$lib."
+      substituteInPlace "$out/lib/pkgconfig/absl_$lib.pc" \
+        --replace-fail "libdir=$out/lib" "libdir=$testing/lib"
+    done
+  '';
+
+  outputChecks.out.disallowedRequisites = [ gtest ];
+
   __structuredAttrs = true;
 
   meta = {
