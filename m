From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heptagon: move override to package.nix
Date: Tue, 24 Feb 2026 18:41:30 +0000
Message-ID: <493748.patch.f4538009d370@nixpkgs.nixlore.dev>
In-Reply-To: <493748@nixpkgs.nixlore.dev>
References: <493748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493748/commits/f4538009d3700f294c52acf8dc851f6d654a3b73
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heptagon/package.nix | 6 ++++--
 pkgs/top-level/all-packages.nix      | 4 ----
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/heptagon/package.nix b/pkgs/by-name/he/heptagon/package.nix
index 84c4ad990600..d78715399be8 100644
--- a/pkgs/by-name/he/heptagon/package.nix
+++ b/pkgs/by-name/he/heptagon/package.nix
@@ -3,10 +3,12 @@
   stdenv,
   fetchFromGitLab,
   makeWrapper,
-  ocamlPackages,
+  ocaml-ng,
   fetchpatch,
 }:
-
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_5_3;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "heptagon";
   version = "1.05.00";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1741a298f230..b65c96908e1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4329,10 +4329,6 @@ with pkgs;
   haxePackages = recurseIntoAttrs (callPackage ./haxe-packages.nix { });
   inherit (haxePackages) hxcpp;
 
-  heptagon = callPackage ../by-name/he/heptagon/package.nix {
-    ocamlPackages = ocaml-ng.ocamlPackages_5_3;
-  };
-
   dotnetPackages = recurseIntoAttrs (callPackage ./dotnet-packages.nix { });
 
   gwe = callPackage ../tools/misc/gwe {
