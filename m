From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.mtime:_2.1.0_=E2=86=92_2.2.0?=
Date: Thu, 06 Aug 2026 14:10:50 +0000
Message-ID: <549888.patch.c8319baecf62@nixpkgs.nixlore.dev>
In-Reply-To: <549888@nixpkgs.nixlore.dev>
References: <549888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549888/commits/c8319baecf62e9e3bd736c4e7d7bdff5b63f7176
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mtime/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mtime/default.nix b/pkgs/development/ocaml-modules/mtime/default.nix
index 1886491d8c3e..e018c74a2c7b 100644
--- a/pkgs/development/ocaml-modules/mtime/default.nix
+++ b/pkgs/development/ocaml-modules/mtime/default.nix
@@ -8,13 +8,13 @@
   topkg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-mtime";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchurl {
-    url = "https://erratique.ch/software/mtime/releases/mtime-${version}.tbz";
-    sha256 = "sha256-CXyygC43AerZVy4bSD1aKMbi8KOUSfqvm0StiomDTYg=";
+    url = "https://erratique.ch/software/mtime/releases/mtime-${finalAttrs.version}.tbz";
+    hash = "sha256-+SEKB8Sj6xdWpF+ooyl02bXdrTWDw0AEQv3+LJ1j1jY=";
   };
 
   nativeBuildInputs = [
@@ -35,6 +35,5 @@ stdenv.mkDerivation rec {
     inherit (ocaml.meta) platforms;
     maintainers = [ lib.maintainers.vbgl ];
     license = lib.licenses.bsd3;
-    broken = !(lib.versionAtLeast ocaml.version "4.08");
   };
-}
+})
