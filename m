From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrfs: don't stop scrub on suspend when on a recent kernel
Date: Thu, 03 Sep 2026 15:41:55 +0000
Message-ID: <559560.patch.a893d3898c60@nixpkgs.nixlore.dev>
In-Reply-To: <559560@nixpkgs.nixlore.dev>
References: <559560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559560/commits/a893d3898c60c437221abaf200e730be2eddfcb6
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is now a feature in the kernel: https://kernelnewbies.org/Linux_6.19#Btrfs_improvements
---
 nixos/modules/tasks/filesystems/btrfs.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index e3f3fe29e3ae..80661e8e3af7 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -183,12 +183,12 @@ in
             nameValuePair "btrfs-scrub-${fs'}" {
               description = "btrfs scrub on ${fs}";
               documentation = [ "man:btrfs-scrub(8)" ];
-              # scrub prevents suspend2ram or proper shutdown
-              conflicts = [
+              # scrub prevents suspend2ram or proper shutdown on linux < 6.19
+              conflicts = lib.optionals (lib.versionOlder config.boot.kernelPackages.kernel.version "6.19") [
                 "shutdown.target"
                 "sleep.target"
               ];
-              before = [
+              before = lib.optionals (lib.versionOlder config.boot.kernelPackages.kernel.version "6.19") [
                 "shutdown.target"
                 "sleep.target"
               ];
