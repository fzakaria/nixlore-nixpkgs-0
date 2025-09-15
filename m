From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/immich: only start after reaching postgresql.service
Date: Mon, 15 Sep 2025 12:31:01 +0000
Message-ID: <443145.patch.621003091435@nixpkgs.nixlore.dev>
In-Reply-To: <443145@nixpkgs.nixlore.dev>
References: <443145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443145/commits/621003091435ba5bab1d57add57cbf18673c9bbd
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this dependency, we may run into a race condition, especially in
our tests.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 1a244577826a5bb1aedcf2eb3350095320ccfb1a)
---
 nixos/modules/services/web-apps/immich.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 28e89709afde..4928e83f044a 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -330,7 +330,8 @@ in
 
     systemd.services.immich-server = {
       description = "Immich backend server (Self-hosted photo and video backup solution)";
-      after = [ "network.target" ];
+      requires = lib.mkIf cfg.database.enable [ "postgresql.service" ];
+      after = [ "network.target" ] ++ lib.optionals cfg.database.enable [ "postgresql.service" ];
       wantedBy = [ "multi-user.target" ];
       inherit (cfg) environment;
       path = [
@@ -357,7 +358,8 @@ in
 
     systemd.services.immich-machine-learning = mkIf cfg.machine-learning.enable {
       description = "immich machine learning";
-      after = [ "network.target" ];
+      requires = lib.mkIf cfg.database.enable [ "postgresql.service" ];
+      after = [ "network.target" ] ++ lib.optionals cfg.database.enable [ "postgresql.service" ];
       wantedBy = [ "multi-user.target" ];
       inherit (cfg.machine-learning) environment;
       serviceConfig = commonServiceConfig // {
