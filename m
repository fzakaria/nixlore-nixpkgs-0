From: "Preston Corless" <pgattic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/traccar: fix shellcheck warning in preStart script
Date: Wed, 08 Jul 2026 22:28:20 +0000
Message-ID: <539734.patch.fdf59acde3b3@nixpkgs.nixlore.dev>
In-Reply-To: <539734@nixpkgs.nixlore.dev>
References: <539734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539734/commits/fdf59acde3b34d6e1d8c17a8522d7c9dc5e119e5
X-GitHub-Login: pgattic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quote variable in `umask "$old_umask"` to satisfy shellcheck SC2086.
---
 nixos/modules/services/monitoring/traccar.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/traccar.nix b/nixos/modules/services/monitoring/traccar.nix
index e1e73dc93e02..12622da99eb8 100644
--- a/nixos/modules/services/monitoring/traccar.nix
+++ b/nixos/modules/services/monitoring/traccar.nix
@@ -102,7 +102,7 @@ in
           ${lib.getExe pkgs.envsubst} \
             -i ${configuration} \
             -o ${configFilePath}
-          umask $old_umask
+          umask "$old_umask"
         '';
 
         serviceConfig = {
