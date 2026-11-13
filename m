From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/manyfold: module improvements
Date: Fri, 13 Nov 2026 13:08:37 +0000
Message-ID: <587670.patch.b8c978aaa82c@nixpkgs.nixlore.dev>
In-Reply-To: <587670@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670/commits/b8c978aaa82c3a211e97d377d8db6e8750998633
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add ngi team
- add f3d and imagemagick to path
- add BUNDLE_WITHOUT to ignore test dependencies
- move test decleration to alphabetical order
- format with nixfmt
---
 nixos/modules/services/web-apps/manyfold.nix | 9 +++++++--
 nixos/tests/all-tests.nix                    | 2 +-
 nixos/tests/web-apps/manyfold.nix            | 2 +-
 3 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/manyfold.nix b/nixos/modules/services/web-apps/manyfold.nix
index eca7118454f1..cd666601efc2 100644
--- a/nixos/modules/services/web-apps/manyfold.nix
+++ b/nixos/modules/services/web-apps/manyfold.nix
@@ -8,7 +8,7 @@ let
   cfg = config.services.manyfold;
 in
 {
-  meta.maintainers = with lib.maintainers; [ prince213 ];
+  meta.teams = with lib.teams; [ ngi ];
 
   options.services.manyfold = {
     enable = lib.mkEnableOption "Manyfold, an ActivityPub-powered tool for storing and sharing 3D models";
@@ -72,6 +72,8 @@ in
 
       path = [
         pkgs.file
+        pkgs.f3d
+        pkgs.imagemagick
         cfg.package
       ];
 
@@ -81,6 +83,7 @@ in
           pkgs.assimp
           pkgs.libarchive
         ];
+        BUNDLE_WITHOUT = "development:test";
         RACK_ENV = "production";
         RAILS_ENV = "production";
         NODE_ENV = "production";
@@ -106,7 +109,9 @@ in
       users.${cfg.user} = {
         inherit (cfg) group;
         isSystemUser = true;
-        extraGroups = lib.optional (config.services.redis.servers.manyfold.port == 0) config.services.redis.servers.manyfold.group;
+        extraGroups = lib.optional (
+          config.services.redis.servers.manyfold.port == 0
+        ) config.services.redis.servers.manyfold.group;
       };
     };
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 13f8a6cb610f..866276fb7ed6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1102,9 +1102,9 @@ in
   mailman = runTest ./mailman.nix;
   mailpit = runTest ./mailpit.nix;
   man = runTest ./man.nix;
+  manyfold = runTest ./web-apps/manyfold.nix;
   mariadb-galera = handleTest ./mysql/mariadb-galera.nix { };
   marytts = runTest ./marytts.nix;
-  manyfold = runTest ./web-apps/manyfold.nix;
   mastodon = recurseIntoAttrs (handleTest ./web-apps/mastodon { inherit handleTestOn; });
   mate = runTest ./mate.nix;
   mate-wayland = runTest ./mate-wayland.nix;
diff --git a/nixos/tests/web-apps/manyfold.nix b/nixos/tests/web-apps/manyfold.nix
index 3332801b28fb..57960b299d0d 100644
--- a/nixos/tests/web-apps/manyfold.nix
+++ b/nixos/tests/web-apps/manyfold.nix
@@ -2,7 +2,7 @@
 
 {
   name = "manyfold";
-  meta.maintainers = with lib.maintainers; [ prince213 ];
+  meta.teams = with lib.teams; [ ngi ];
 
   nodes = {
     machine =
