From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_fstar:_2025.03.25_=E2=86=92_2025.08.07?=
Date: Tue, 19 Aug 2025 04:34:57 +0000
Message-ID: <434902.patch.1eff09f25de4@nixpkgs.nixlore.dev>
In-Reply-To: <434902@nixpkgs.nixlore.dev>
References: <434902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434902/commits/1eff09f25de4149c1898ae577495f28151665b41
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fstar/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fs/fstar/package.nix b/pkgs/by-name/fs/fstar/package.nix
index 03f9d1cbfa26..fc810157836f 100644
--- a/pkgs/by-name/fs/fstar/package.nix
+++ b/pkgs/by-name/fs/fstar/package.nix
@@ -1,7 +1,6 @@
 {
   callPackage,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
   lib,
   makeWrapper,
@@ -14,26 +13,19 @@
 
 let
   # The version of ocaml fstar uses.
-  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+  ocamlPackages = ocaml-ng.ocamlPackages_5_3;
 
   fstarZ3 = callPackage ./z3 { };
 in
 ocamlPackages.buildDunePackage rec {
   pname = "fstar";
-  version = "2025.03.25";
+  version = "2025.08.07";
 
   src = fetchFromGitHub {
     owner = "FStarLang";
     repo = "FStar";
     rev = "v${version}";
-    hash = "sha256-PhjfThXF6fJlFHtNEURG4igCnM6VegWODypmRvnZPdA=";
-  };
-
-  # Compatibility with sedlex ≥ 3.5
-  patches = fetchpatch {
-    url = "https://github.com/FStarLang/FStar/commit/11aff952b955d2c9582515ee2d64ca6993ce1b73.patch";
-    hash = "sha256-HlppygegUAYYPDVSzFJvMHXdDSoug636bFa19v3TGkc=";
-    excludes = [ "fstar.opam" ];
+    hash = "sha256-IfwMLMbyC1+iPIG48zm6bzhKCHKPOpVaHdlLhU5g3co=";
   };
 
   nativeBuildInputs = [
