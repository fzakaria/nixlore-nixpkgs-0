From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] haskellPackages: regenerate hackage packages after libsoup_2_4 drop
Date: Sun, 07 Jun 2026 22:46:48 +0000
Message-ID: <529295.patch.1e4bb05fbdca@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/1e4bb05fbdca28db4047fe270851b21357e66ad5
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/transitive-broken.yaml  | 11 +++++++++++
 pkgs/development/haskell-modules/hackage-packages.nix | 11 +++++++++--
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index a4af0c13080c..3c0778f58658 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -730,6 +730,7 @@ dont-distribute-packages:
  - dhscanner-kbgen
  - dia-functions
  - diagrams-html5
+ - diagrams-reflex
  - diagrams-wx
  - dialog
  - difference-monoid
@@ -1102,6 +1103,7 @@ dont-distribute-packages:
  - ghc-plugs-out
  - ghc-session
  - ghci-pretty
+ - ghcjs-dom-hello
  - ghcjs-dom-webkit
  - ghcjs-hplay
  - ght
@@ -1109,6 +1111,7 @@ dont-distribute-packages:
  - gi-ges
  - gi-gstpbutils
  - gi-gtk-declarative-app-simple
+ - gi-webkit2
  - git-config
  - git-fmt
  - git-gpush
@@ -1864,6 +1867,8 @@ dont-distribute-packages:
  - jordan-servant-client
  - jordan-servant-openapi
  - jordan-servant-server
+ - jsaddle-hello
+ - jsaddle-webkit2gtk
  - jsaddle-webkitgtk
  - jsc
  - JsContracts
@@ -2015,6 +2020,7 @@ dont-distribute-packages:
  - legion-discovery
  - legion-discovery-client
  - legion-extra
+ - leksah
  - leksah-server
  - lens-utils
  - lenz
@@ -2850,9 +2856,12 @@ dont-distribute-packages:
  - refh
  - reflex-animation
  - reflex-backend-wai
+ - reflex-dom
+ - reflex-dom-colonnade
  - reflex-gloss-scene
  - reflex-libtelnet
  - reflex-localize
+ - reflex-localize-dom
  - reflex-monad-auth
  - refractor
  - refurb
@@ -3408,6 +3417,7 @@ dont-distribute-packages:
  - techlab
  - telegram-bot
  - telegram-raw-api
+ - templates
  - temporal-sdk
  - ten-lens
  - ten-unordered-containers
@@ -3485,6 +3495,7 @@ dont-distribute-packages:
  - trasa-client
  - trasa-extra
  - trasa-form
+ - trasa-reflex
  - trasa-server
  - trasa-th
  - TreeCounter
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a8e594f12c1f..e4046f6bc884 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -197730,6 +197730,7 @@ self: {
       ];
       description = "reflex backend for diagrams drawing EDSL";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -274678,7 +274679,7 @@ self: {
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs) libsoup_2_4; };
+  ) { libsoup_2_4 = null; };
 
   gi-soup3 = callPackage (
     {
@@ -427963,6 +427964,7 @@ self: {
       ];
       description = "Haskell IDE written in Haskell";
       license = "GPL";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "leksah";
     }
   ) { inherit (pkgs) gtk3; };
@@ -584909,6 +584911,7 @@ self: {
       ];
       description = "Functional Reactive Web Apps with Reflex";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.maralorn ];
     }
   ) { };
@@ -584980,6 +584983,7 @@ self: {
       ];
       description = "Use colonnade with reflex-dom";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -586042,6 +586046,7 @@ self: {
       description = "Helper widgets for reflex-localize";
       license = lib.licenses.mit;
       badPlatforms = [ "aarch64-linux" ] ++ lib.platforms.darwin;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -650798,7 +650803,7 @@ self: {
       mainProgram = "spike";
       broken = true;
     }
-  ) { inherit (pkgs) libsoup_2_4; };
+  ) { libsoup_2_4 = null; };
 
   spine = callPackage (
     { mkDerivation, base }:
@@ -693001,6 +693006,7 @@ self: {
       ];
       description = "Out of the box reflex-dom elements";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -714350,6 +714356,7 @@ self: {
       ];
       description = "Reactive Type Safe Routing";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
