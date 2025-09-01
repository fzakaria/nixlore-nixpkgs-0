From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.num:_1.1_=E2=86=92_1.6?=
Date: Mon, 01 Sep 2025 19:11:25 +0000
Message-ID: <439295.patch.695187d203bd@nixpkgs.nixlore.dev>
In-Reply-To: <439295@nixpkgs.nixlore.dev>
References: <439295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439295/commits/695187d203bdee681c4c485b5fa60a85f61e8fdf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/num/default.nix | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/num/default.nix b/pkgs/development/ocaml-modules/num/default.nix
index c0149728817d..7833b03b8f1a 100644
--- a/pkgs/development/ocaml-modules/num/default.nix
+++ b/pkgs/development/ocaml-modules/num/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   ocaml,
   findlib,
   withStatic ? false,
@@ -10,22 +9,21 @@
 
 stdenv.mkDerivation (
   rec {
-    version = "1.1";
+    version = "1.6";
     pname = "ocaml${ocaml.version}-num";
     src = fetchFromGitHub {
       owner = "ocaml";
       repo = "num";
-      rev = "v${version}";
-      sha256 = "0a4mhxgs5hi81d227aygjx35696314swas0vzy3ig809jb7zq4h0";
+      tag = "v${version}";
+      hash = "sha256-JWn0WBsbKpiUlxRDaXmwXVbL2WhqQIDrXiZk1aXeEtQ=";
     };
 
-    patches = [
-      (fetchpatch {
-        url = "https://github.com/ocaml/num/commit/6d4c6d476c061298e6385e8a0864f083194b9307.patch";
-        sha256 = "18zlvb5n327q8y3c52js5dvyy29ssld1l53jqng8m9w1k24ypi0b";
-      })
-    ]
-    ++ lib.optional withStatic ./enable-static.patch;
+    patches = lib.optional withStatic ./enable-static.patch;
+
+    postPatch = ''
+      substituteInPlace num.opam --replace-fail '1.7~dev' "${version}"
+      substituteInPlace src/Makefile --replace-fail "cp META.num META" "mv META.num META"
+    '';
 
     nativeBuildInputs = [
       ocaml
@@ -36,6 +34,8 @@ stdenv.mkDerivation (
 
     createFindlibDestdir = true;
 
+    installTargets = "findlib-install";
+
     meta = {
       description = "Legacy Num library for arbitrary-precision integer and rational arithmetic";
       license = lib.licenses.lgpl21;
