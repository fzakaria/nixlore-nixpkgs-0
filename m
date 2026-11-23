From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.brr:_0.0.9_=E2=86=92_0.1.0?=
Date: Mon, 23 Nov 2026 01:11:04 +0000
Message-ID: <591926.patch.805b26b51762@nixpkgs.nixlore.dev>
In-Reply-To: <591926@nixpkgs.nixlore.dev>
References: <591926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591926/commits/805b26b51762ff92f91a8d63828106a5687be368
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/brr/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/brr/default.nix b/pkgs/development/ocaml-modules/brr/default.nix
index 9fce0b33f8f4..21c8a9bd79f9 100644
--- a/pkgs/development/ocaml-modules/brr/default.nix
+++ b/pkgs/development/ocaml-modules/brr/default.nix
@@ -12,10 +12,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-brr";
-  version = "0.0.9";
+  version = "0.1.0";
   src = fetchurl {
     url = "https://erratique.ch/software/brr/releases/brr-${finalAttrs.version}.tbz";
-    hash = "sha256-Zuh+DRpGxB8DxrLnLyf8Ok+YJDQwWiaI59HlZKdD4Jk=";
+    hash = "sha256-hch4Qy3nUjA78U5tPs85zJNKId02SgspFhYXIdKMIOA=";
   };
   buildInputs = [
     ocaml
@@ -35,5 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.vbgl ];
     inherit (ocaml.meta) platforms;
+    broken = lib.versionOlder js_of_ocaml-compiler.version "6.5.0";
   };
 })
