From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] haskellPackages: regenerate hackage packages after gnome2 drop
Date: Thu, 23 Jul 2026 14:52:53 +0000
Message-ID: <544888.patch.c3f49068d7ec@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/c3f49068d7ecfa58eea6c762724588cb31841ff4
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/transitive-broken.yaml       | 1 +
 pkgs/development/haskell-modules/hackage-packages.nix      | 7 ++++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 1a2ff4b293bb..3c0778f58658 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1320,6 +1320,7 @@ dont-distribute-packages:
  - Hashell
  - hashflare
  - hask-home
+ - haskanoid
  - haskdeep
  - haskeem
  - haskell-admin
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 757ef24339fd..03e607799d77 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -258270,7 +258270,7 @@ self: {
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs.gnome2) GConf; };
+  ) { GConf = null; };
 
   gd =
     callPackage
@@ -279720,7 +279720,7 @@ self: {
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs.gnome2) libglade; };
+  ) { libglade = null; };
 
   gladexml-accessor = callPackage (
     {
@@ -295103,7 +295103,7 @@ self: {
       )
       {
         inherit (pkgs) gtk2;
-        inherit (pkgs.gnome2) gtkglext;
+        inherit (pkgs) gtkglext;
         inherit (pkgs) libGLU;
         inherit (pkgs) libice;
         inherit (pkgs) libsm;
@@ -309381,6 +309381,7 @@ self: {
       ];
       description = "A breakout game written in Yampa using SDL";
       license = "unknown";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "haskanoid";
     }
   ) { };
