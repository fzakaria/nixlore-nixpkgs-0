From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toml11: use system `doctest` & `nlohmann_json`
Date: Thu, 09 Oct 2025 07:04:14 +0000
Message-ID: <450200.patch.e463f5829797@nixpkgs.nixlore.dev>
In-Reply-To: <450200@nixpkgs.nixlore.dev>
References: <450200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450200/commits/e463f5829797978e60e6ae95dfa832a319adad52
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toml11/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
index 48d01e379b0f..dd5924edd489 100644
--- a/pkgs/by-name/to/toml11/package.nix
+++ b/pkgs/by-name/to/toml11/package.nix
@@ -3,7 +3,9 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  doctest,
   fetchpatch,
+  nlohmann_json,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,8 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ToruNiina";
     repo = "toml11";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NnM+I43UVcd72Y9h+ysAAc7s5gZ78mjVwIMReTJ7G5M=";
-    fetchSubmodules = true;
+    hash = "sha256-sgWKYxNT22nw376ttGsTdg0AMzOwp8QH3E8mx0BZJTQ=";
   };
 
   patches = [
@@ -26,12 +27,22 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # Required to use the system `doctest` over upstream's submodule
+  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    substituteInPlace tests/*.{c,h}pp \
+      --replace-warn '"doctest.h"' '"doctest/doctest.h"'
+  '';
+
   nativeBuildInputs = [
     cmake
   ];
   cmakeFlags = [
     (lib.cmakeBool "TOML11_BUILD_TOML_TESTS" finalAttrs.finalPackage.doCheck)
   ];
+  checkInputs = [
+    doctest
+    nlohmann_json
+  ];
   doCheck = true;
 
   meta = {
