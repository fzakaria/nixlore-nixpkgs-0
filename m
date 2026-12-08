From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tomlplusplus: 3.4.0 -> 3.5.1
Date: Tue, 08 Dec 2026 12:39:23 +0000
Message-ID: <599222.patch.1ec5f638e0d2@nixpkgs.nixlore.dev>
In-Reply-To: <599222@nixpkgs.nixlore.dev>
References: <599222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599222/commits/1ec5f638e0d20d24c4c109d03fc3dbba5c884075
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/marzer/tomlplusplus/releases/tag/v3.5.0
https://github.com/marzer/tomlplusplus/releases/tag/v3.5.1

https://github.com/marzer/tomlplusplus/issues/328

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 8851d37f0024c5235259dbd8ee3a1573dc13c62e)
---
 pkgs/by-name/to/tomlplusplus/package.nix | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index 61f2adad6191..8ee0352488db 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -1,7 +1,6 @@
 {
   cmake,
   fetchFromGitHub,
-  fetchpatch2,
   glibcLocales,
   lib,
   meson,
@@ -14,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomlplusplus";
-  version = "3.4.0";
+  version = "3.5.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -23,19 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "marzer";
     repo = "tomlplusplus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h5tbO0Rv2tZezY58yUbyRVpsfRjY3i+5TPkkxr6La8M=";
+    hash = "sha256-I10kkBxE5h052ZN2MfZVguk23XCxO/vQCeDkEXAcpto=";
   };
 
-  patches = [
-    # TODO: Remove this patch at the next update
-    # https://github.com/marzer/tomlplusplus/pull/233
-    (fetchpatch2 {
-      name = "tomlplusplus-install-example-programs.patch";
-      url = "https://github.com/marzer/tomlplusplus/commit/8128eb632325d1820f4d17dd8250dcda6ab07743.patch";
-      hash = "sha256-7m2P+e1/OASHrzm9LSy6RnayS/kGxFC82xOyGBGXeG0=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     cmake
@@ -48,8 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    "-Dbuild_tests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
-    "-Dbuild_examples=true"
+    (lib.mesonBool "build_examples" true)
+    (lib.mesonBool "build_lib" true) # build_tests and build_examples already imply build_lib
+    (lib.mesonBool "build_tests" finalAttrs.finalPackage.doCheck)
   ];
 
   # locale tests seem to only work with glibc
