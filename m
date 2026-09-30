From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sv-lang: 11.0 -> 12.0
Date: Wed, 30 Sep 2026 20:54:48 +0000
Message-ID: <568778.patch.465e62e6d08e@nixpkgs.nixlore.dev>
In-Reply-To: <568778@nixpkgs.nixlore.dev>
References: <568778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568778/commits/465e62e6d08e7d57eb062309dc8e6586e05b444d
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/sv-lang/package.nix | 25 ++++++++-----------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index b23f3d0512c8..6d2e300dbd3a 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   boost,
   catch2_3,
   cmake,
@@ -11,38 +10,29 @@
   llvmPackages,
   mimalloc,
   python3,
+  tomlplusplus,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sv-lang";
-  version = "11.0";
+  version = "12.0";
 
   src = fetchFromGitHub {
     owner = "MikePopoloski";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-popHzwX0qwv2POAl7/qX3e//OwJRXGtSl9xogpSn2LI=";
+    hash = "sha256-s52DzaOdVdXLahJ5fn92V5VhTgzdd3xYuIlWByq58+0=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fmt-12.2.patch";
-      url = "https://github.com/MikePopoloski/slang/commit/5a898b4b9225d281902fcd59fe4732b1561677d2.patch";
-      excludes = [ "tests/unittests/diagnostics/WaiverTests.cpp" ];
-      hash = "sha256-Y+GG8UINWXh7eTXEweM42oPY8ByP4DQYgTjSLukz4I4=";
-    })
-  ];
-
-  patchFlags = [
-    "-p1"
-    "-F3"
-  ];
-
   cmakeFlags = [
     # fix for https://github.com/NixOS/nixpkgs/issues/144170
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DCMAKE_INSTALL_LIBDIR=lib"
 
+    (lib.cmakeBool "SLANG_USE_SYSTEM_FMT" true)
+    (lib.cmakeBool "SLANG_USE_SYSTEM_BOOST" true)
+    (lib.cmakeBool "SLANG_USE_SYSTEM_TOMLPLUSPLUS" true)
+
     "-DSLANG_INCLUDE_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
   ];
 
@@ -64,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     fmt
     mimalloc
+    tomlplusplus
     # though only used in tests, cmake will complain its absence when configuring
     catch2_3
   ];
