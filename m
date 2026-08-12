From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/30] rPackages.buildRPackage: remove unneeded deps
Date: Wed, 12 Aug 2026 22:46:09 +0000
Message-ID: <552051.patch.196647045609@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/19664704560935f99bb1e47ed43e6842e3dfc2aa
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix        |  1 -
 .../development/r-modules/generic-builder.nix | 19 -------------------
 2 files changed, 20 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f96c482b44b7..fdbbec213fce 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -25,7 +25,6 @@ let
 
   buildRPackage = pkgs.callPackage ./generic-builder.nix {
     inherit R;
-    inherit (pkgs) gettext gfortran;
   };
 
   # Generates package templates given per-repository settings
diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index 70521d3e22ee..50b8d70c0cc3 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -4,9 +4,6 @@
   R,
   xvfb-run,
   util-linux,
-  gettext,
-  gfortran,
-  libiconv,
 }:
 
 attrs:
@@ -25,25 +22,10 @@ stdenv.mkDerivation (
       (attrs.nativeBuildInputs or [ ])
       ++ [
         R
-        gettext
       ]
       ++ lib.optionals finalAttrs.requireX [
         util-linux
         xvfb-run
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        gfortran
-      ];
-
-    buildInputs =
-      (attrs.buildInputs or [ ])
-      ++ [
-        R
-        gettext
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        gfortran
-        libiconv
       ];
 
     enableParallelBuilding = true;
@@ -123,7 +105,6 @@ stdenv.mkDerivation (
     # if not listed, the passed value will override the default value
     "name"
     "nativeBuildInputs"
-    "buildInputs"
     "env"
     "installFlags"
     "postFixup"
