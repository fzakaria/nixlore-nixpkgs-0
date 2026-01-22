From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ada: add simdutf as build input and enable tests
Date: Thu, 22 Jan 2026 16:40:05 +0000
Message-ID: <482746.patch.3386d08ee632@nixpkgs.nixlore.dev>
In-Reply-To: <482746@nixpkgs.nixlore.dev>
References: <482746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482746/commits/3386d08ee632c2b1bd6f7ea89c6b2943037f74a9
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/ada/package.nix | 49 +++++++++++++++++++++++++++++----
 1 file changed, 44 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
index c6c8a6cd5192..9c452cb9f5e0 100644
--- a/pkgs/by-name/ad/ada/package.nix
+++ b/pkgs/by-name/ad/ada/package.nix
@@ -2,28 +2,66 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
+  gbenchmark,
+  gtest,
+  simdjson,
+  simdutf,
+  testers,
+  validatePkgConfig,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ada";
   version = "3.4.1";
 
   src = fetchFromGitHub {
     owner = "ada-url";
     repo = "ada";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2xrued35FRqmtZjrMTBtl5r/TB/pXNhhcKOfuwjxrhc=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  patches = [
+    # TODO: remove once included in a release.
+    (fetchpatch2 {
+      url = "https://github.com/ada-url/ada/commit/899e14e1a07fb5ed9ea2589f0397c2f332abf693.patch?full_index=1";
+      hash = "sha256-Vd4Y6xDxkse+MKbvTvNzIoZpjaBOb+qltCiPP4xObS8=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    validatePkgConfig
+  ];
+  buildInputs = [ simdutf ];
+
+  doCheck = true;
+  checkInputs = [
+    simdjson
+    gtest
+    gbenchmark
+  ];
 
   cmakeFlags = [
     # uses CPM that requires network access
     (lib.cmakeBool "ADA_TOOLS" false)
-    (lib.cmakeBool "ADA_TESTING" false)
+    (lib.cmakeBool "ADA_TESTING" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "ADA_USE_SIMDUTF" true)
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeBool "CPM_USE_LOCAL_PACKAGES" true)
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "WHATWG-compliant and fast URL parser written in modern C";
     homepage = "https://github.com/ada-url/ada";
@@ -33,5 +71,6 @@ stdenv.mkDerivation rec {
     ];
     maintainers = with lib.maintainers; [ nickcao ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "ada" ];
   };
-}
+})
