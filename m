From: "barsikus007" <barsikus07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncoid: fix missing user attribute in serviceConfig.BindPaths When `services.syncoid.user` is configured, "syncoid" user will not be created, resulting in an evaluation error
Date: Mon, 12 Oct 2026 12:27:32 +0000
Message-ID: <573177.patch.ab558895457b@nixpkgs.nixlore.dev>
In-Reply-To: <573177@nixpkgs.nixlore.dev>
References: <573177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573177/commits/ab558895457b3e7fb18baa98717cb4cadbf9782d
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/syncoid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index 6f46f9c3e242..ad50b6c12e1f 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -435,7 +435,7 @@ in
               BindPaths = [
                 "/dev/zfs"
                 # Required if outside of /var
-                config.users.users.syncoid.home
+                config.users.users.${cfg.user}.home
               ];
               BindReadOnlyPaths = [
                 builtins.storeDir
