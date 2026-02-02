From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sawjap: remove let binding and qualify references
Date: Mon, 02 Feb 2026 00:25:54 +0000
Message-ID: <486106.patch.e62639a497a0@nixpkgs.nixlore.dev>
In-Reply-To: <486106@nixpkgs.nixlore.dev>
References: <486106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486106/commits/e62639a497a0d221247b15447c112d46fa879dff
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sawjap/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sa/sawjap/package.nix b/pkgs/by-name/sa/sawjap/package.nix
index db15be311087..4bc3c3e2d3a8 100644
--- a/pkgs/by-name/sa/sawjap/package.nix
+++ b/pkgs/by-name/sa/sawjap/package.nix
@@ -1,24 +1,23 @@
-{ stdenv, ocamlPackages }:
-
-let
-  inherit (ocamlPackages) ocaml findlib sawja;
-in
+{
+  stdenv,
+  ocamlPackages,
+}:
 
 stdenv.mkDerivation {
 
   pname = "sawjap";
 
-  inherit (sawja) src version;
+  inherit (ocamlPackages.sawja) src version;
 
   prePatch = "cd test";
 
   strictDeps = true;
 
   nativeBuildInputs = [
-    ocaml
-    findlib
+    ocamlPackages.ocaml
+    ocamlPackages.findlib
   ];
-  buildInputs = [ sawja ];
+  buildInputs = [ ocamlPackages.sawja ];
 
   buildPhase = ''
     runHook preBuild
@@ -29,7 +28,7 @@ stdenv.mkDerivation {
 
   dontInstall = true;
 
-  meta = sawja.meta // {
+  meta = ocamlPackages.sawja.meta // {
     description = "Pretty-print .class files";
     mainProgram = "sawjap";
   };
