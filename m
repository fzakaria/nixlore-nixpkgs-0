From: "Graham Dennis" <graham.dennis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s2geometry: 0.12.0 -> 0.14.0
Date: Wed, 21 Oct 2026 02:10:28 +0000
Message-ID: <576645.patch.6a5138a74c29@nixpkgs.nixlore.dev>
In-Reply-To: <576645@nixpkgs.nixlore.dev>
References: <576645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576645/commits/6a5138a74c29689e917bf02c2d95f8a43776603c
X-GitHub-Login: GrahamDennis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google/s2geometry/releases/tag/v0.13.0
https://github.com/google/s2geometry/releases/tag/v0.13.1
https://github.com/google/s2geometry/releases/tag/v0.14.0

0.13.0 and later require abseil-cpp LTS 20250814, so move the pin from
abseil-cpp_202407 to abseil-cpp_202508. The default abseil-cpp (202608)
does not work: it removed absl/base/internal/throw_delegate.h.

Since 0.14.0, OpenSSL is only needed by the tests, and the test suite
fetches googletest and benchmark with FetchContent. Point FetchContent
at the nixpkgs sources and enable the tests.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/s2/s2geometry/package.nix | 29 +++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/s2/s2geometry/package.nix b/pkgs/by-name/s2/s2geometry/package.nix
index feb287ecd6f4..fc384d8f2915 100644
--- a/pkgs/by-name/s2/s2geometry/package.nix
+++ b/pkgs/by-name/s2/s2geometry/package.nix
@@ -1,7 +1,9 @@
 {
-  abseil-cpp_202407,
+  abseil-cpp_202508,
   cmake,
   fetchFromGitHub,
+  gbenchmark,
+  gtest,
   stdenv,
   lib,
   pkg-config,
@@ -13,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "s2geometry";
-  version = "0.12.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "s2geometry";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-stH1iO4AEL+VZizntUzhvADNOKX333o3QSOz+WOBZ5Q=";
+    sha256 = "sha256-mdwxHgpnyyBX/hYiK43b8Qae5ffEZQZ9fVQlerX43VA=";
   };
 
   nativeBuildInputs = [
@@ -29,18 +31,31 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_CXX_STANDARD" cxxStandard)
-    # incompatible with our version of gtest
-    (lib.cmakeBool "BUILD_TESTS" false)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    # The test suite downloads googletest and benchmark with FetchContent;
+    # point it at the sources from nixpkgs instead.
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_BENCHMARK" "${gbenchmark.src}")
+    (lib.cmakeBool "INSTALL_GTEST" false)
   ];
 
-  buildInputs = [
+  # OpenSSL is only used by the bignum test since 0.14.0.
+  buildInputs = lib.optionals finalAttrs.finalPackage.doCheck [
     openssl
   ];
 
   propagatedBuildInputs = [
-    (abseil-cpp_202407.override { inherit cxxStandard; })
+    # 0.13.0 and later require abseil-cpp LTS 20250814.
+    (abseil-cpp_202508.override { inherit cxxStandard; })
   ];
 
+  doCheck = true;
+
+  # Only installed when tests are built; keep the output independent of doCheck.
+  postInstall = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    rm $out/lib/libs2testing.a
+  '';
+
   meta = {
     changelog = "https://github.com/google/s2geometry/releases/tag/v${finalAttrs.version}";
     description = "Computational geometry and spatial indexing on the sphere";
