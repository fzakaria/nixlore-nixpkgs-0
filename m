From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dune: remove top-level inherit, modernize
Date: Sat, 31 Jan 2026 18:58:19 +0000
Message-ID: <485689.patch.acbf524b7a7c@nixpkgs.nixlore.dev>
In-Reply-To: <485689@nixpkgs.nixlore.dev>
References: <485689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485689/commits/acbf524b7a7cc135c431b85b4751cd0f87469352
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dune/package.nix | 10 ++++++++--
 pkgs/top-level/all-packages.nix  |  5 +----
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/du/dune/package.nix b/pkgs/by-name/du/dune/package.nix
index 9dfc90173f12..8885c89072ba 100644
--- a/pkgs/by-name/du/dune/package.nix
+++ b/pkgs/by-name/du/dune/package.nix
@@ -2,10 +2,13 @@
   lib,
   stdenv,
   fetchurl,
-  ocamlPackages,
+  buildPackages,
   version ? "3.20.2",
 }:
-
+let
+  # needed for pkgsStatic
+  inherit (buildPackages.buildPackages) ocamlPackages;
+in
 stdenv.mkDerivation {
   pname = "dune";
   inherit version;
@@ -29,7 +32,10 @@ stdenv.mkDerivation {
     findlib
   ];
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   strictDeps = true;
+  __structuredAttrs = true;
 
   buildFlags = [ "release" ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56710e0eb31d..dc4e3eb62854 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1706,12 +1706,9 @@ with pkgs;
 
   dune_2 = callPackage ../by-name/du/dune/package.nix {
     version = "2.9.3";
-    inherit ocamlPackages;
   };
 
-  dune_3 = callPackage ../by-name/du/dune/package.nix {
-    inherit ocamlPackages;
-  };
+  dune_3 = callPackage ../by-name/du/dune/package.nix { };
 
   dvc = with python3.pkgs; toPythonApplication dvc;
 
