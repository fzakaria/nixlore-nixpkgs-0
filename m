From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libr3: migrate to pcre2 and modernize
Date: Mon, 14 Sep 2026 15:51:34 +0000
Message-ID: <563264.patch.c25d7347ad35@nixpkgs.nixlore.dev>
In-Reply-To: <563264@nixpkgs.nixlore.dev>
References: <563264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563264/commits/c25d7347ad3599ba81e8580c6f9f858c82b6fdba
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/356387

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libr3/package.nix | 32 ++++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libr3/package.nix b/pkgs/by-name/li/libr3/package.nix
index 647b91eb1f83..84634b32c60d 100644
--- a/pkgs/by-name/li/libr3/package.nix
+++ b/pkgs/by-name/li/libr3/package.nix
@@ -2,21 +2,25 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pcre,
+  pcre2,
   pkg-config,
   check,
   autoreconfHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "r3";
-  version = "1.3.4";
+  pname = "libr3";
+  version = "2.0.0-unstable-2025-11-24";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "c9s";
     repo = "r3";
-    rev = finalAttrs.version;
-    sha256 = "09cixbms817p6nb77wz3rxp0znnac8ybycvsrrzgwlbfn58a3zwl";
+    rev = "b07a1d4dfe02766f104307ec8f00bb74c549bdd4";
+    hash = "sha256-qsnkzciPuBoz2ZJWQUEjieBIY5ix2coFTJaGtDBH6uo=";
   };
 
   nativeBuildInputs = [
@@ -24,15 +28,25 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ check ];
-  propagatedBuildInputs = [ pcre ];
+  buildInputs = [
+    check
+  ];
 
-  strictDeps = true;
+  propagatedBuildInputs = [
+    # $out/lib/pkgconfig/r3.pc uses flags `Libs: -L${libdir} -lr3`
+    # $out/include/r3/r3.h has an include `#include <pcre2.h>`
+    # This makes it impossible to use libr3 without also linking to pcre2, requiring pcre2 to be propagated to consumers.
+    pcre2
+  ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = {
     description = "High-performance path dispatching library";
     homepage = "https://github.com/c9s/r3";
     license = lib.licenses.mit;
+    pkgConfigModules = [
+      "r3"
+    ];
   };
-
 })
