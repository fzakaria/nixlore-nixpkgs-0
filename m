From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages: regenerate hackage packages after cwiid drop
Date: Wed, 22 Jul 2026 15:48:03 +0000
Message-ID: <544595.patch.d6d0c1a3a42e@nixpkgs.nixlore.dev>
In-Reply-To: <544595@nixpkgs.nixlore.dev>
References: <544595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544595/commits/d6d0c1a3a42e5d56ba5065945a7351f99b8a7ffc
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/transitive-broken.yaml  |  1 -
 .../development/haskell-modules/configuration-nix.nix | 11 -----------
 pkgs/development/haskell-modules/hackage-packages.nix |  3 +--
 3 files changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 3c0778f58658..1a2ff4b293bb 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1320,7 +1320,6 @@ dont-distribute-packages:
  - Hashell
  - hashflare
  - hask-home
- - haskanoid
  - haskdeep
  - haskeem
  - haskell-admin
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index a7a440c32513..870f2fac7cf2 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -877,17 +877,6 @@ builtins.intersectAttrs super {
     "--extra-include-dirs=${pkgs.smpeg.dev}/include/smpeg"
   ] super.SDL-mpeg;
 
-  # https://github.com/ivanperez-keera/hcwiid/pull/4
-  hcwiid = overrideCabal (drv: {
-    configureFlags = (drv.configureFlags or [ ]) ++ [
-      "--extra-lib-dirs=${pkgs.bluez.out}/lib"
-      "--extra-lib-dirs=${pkgs.cwiid}/lib"
-      "--extra-include-dirs=${pkgs.cwiid}/include"
-      "--extra-include-dirs=${pkgs.bluez.dev}/include"
-    ];
-    prePatch = ''sed -i -e "/Extra-Lib-Dirs/d" -e "/Include-Dirs/d" "hcwiid.cabal"'';
-  }) super.hcwiid;
-
   # cabal2nix doesn't pick up some of the dependencies.
   ginsu =
     let
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e4046f6bc884..757ef24339fd 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -309381,7 +309381,6 @@ self: {
       ];
       description = "A breakout game written in Yampa using SDL";
       license = "unknown";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "haskanoid";
     }
   ) { };
@@ -325423,7 +325422,7 @@ self: {
       )
       {
         bluetooth = null;
-        inherit (pkgs) cwiid;
+        cwiid = null;
       };
 
   hdaemonize = callPackage (
