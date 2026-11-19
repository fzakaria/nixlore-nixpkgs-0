From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/image/repart: build erofs partitions with 4 KiB blocks
Date: Thu, 19 Nov 2026 06:35:30 +0000
Message-ID: <590246.patch.d179eefbadf0@nixpkgs.nixlore.dev>
In-Reply-To: <590246@nixpkgs.nixlore.dev>
References: <590246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590246/commits/d179eefbadf0e19bdb37301b480598c5833a3447
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since systemd 261.3, systemd-repart passes the image's 512-byte sector
size to mkfs.erofs. libblkid can't identify erofs with blocks that small,
so systemd never marks a dm-verity device on top of it ready.

util-linux fixed this in 4f4105ea201e, which no release has yet. Drop
FileSystemSectorSize once nixpkgs has it:
https://github.com/util-linux/util-linux/commit/4f4105ea201eb069a96a3c983ae1e83afb0d8558

Fixes #590206.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/image/repart.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index e050b6acae5d..443c6b16b476 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -375,7 +375,17 @@ in
             format = pkgs.formats.ini { listsAsDuplicateKeys = true; };
 
             definitionsDirectory = utils.systemdUtils.lib.definitions "repart.d" format (
-              lib.mapAttrs (_n: v: { Partition = v.repartConfig; }) cfg.finalPartitions
+              lib.mapAttrs (_n: v: {
+                Partition =
+                  # systemd-repart formats erofs with the image's sector size as its
+                  # block size, and libblkid can't identify erofs with 512-byte blocks.
+                  # Drop once util-linux has
+                  # https://github.com/util-linux/util-linux/commit/4f4105ea201eb069a96a3c983ae1e83afb0d8558
+                  lib.optionalAttrs ((v.repartConfig.Format or null) == "erofs") {
+                    FileSystemSectorSize = 4096;
+                  }
+                  // v.repartConfig;
+              }) cfg.finalPartitions
             );
 
             mkfsEnv = mkfsOptionsToEnv cfg.mkfsOptions;
