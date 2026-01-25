From: "Viktor Sonesten" <v@tmplt.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncoid: add home directory to serviceConfig.BindPaths
Date: Sun, 25 Jan 2026 14:25:32 +0000
Message-ID: <483650.patch.710fafd1fed6@nixpkgs.nixlore.dev>
In-Reply-To: <483650@nixpkgs.nixlore.dev>
References: <483650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483650/commits/710fafd1fed6ae198d3fb9d35bc334c92e154e2f
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If users.users.syncoid.home is outside of /var (say, under some
/persist on an impermanence system) it is not accessible unless
explicitly added to BindPaths.
---
 nixos/modules/services/backup/syncoid.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index 4fda57e8214c..ad589f57f3d6 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -433,7 +433,11 @@ in
               RestrictSUIDSGID = true;
               RootDirectory = "/run/syncoid/${escapeUnitName name}";
               RootDirectoryStartOnly = true;
-              BindPaths = [ "/dev/zfs" ];
+              BindPaths = [
+                "/dev/zfs"
+                # Required if outside of /var
+                config.users.users.syncoid.home
+              ];
               BindReadOnlyPaths = [
                 builtins.storeDir
                 "/etc"
