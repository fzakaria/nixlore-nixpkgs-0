From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/9]_ocamlPackages.ppx=5Fimport:_mark_as_broken_with_OCa?= =?utf-8?q?ml_=E2=89=A5_5.5?=
Date: Thu, 25 Jun 2026 06:23:52 +0000
Message-ID: <535150.patch.463b1ae1c65e@nixpkgs.nixlore.dev>
In-Reply-To: <535150@nixpkgs.nixlore.dev>
References: <535150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535150/commits/463b1ae1c65ee7436eee40f4bfdd69b1d34bca21
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_import/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ppx_import/default.nix b/pkgs/development/ocaml-modules/ppx_import/default.nix
index fdd59a094f5e..185154a4ec7b 100644
--- a/pkgs/development/ocaml-modules/ppx_import/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_import/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchurl,
+  ocaml,
   buildDunePackage,
   ounit,
   ppx_deriving,
@@ -53,5 +54,6 @@ buildDunePackage {
     description = "Syntax extension for importing declarations from interface files";
     license = lib.licenses.mit;
     homepage = "https://github.com/ocaml-ppx/ppx_import";
+    broken = lib.versionAtLeast ocaml.version "5.5";
   };
 }
