From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] nixos/btrfs: use sha256 instead of sha256_generic
Date: Wed, 20 Aug 2025 16:40:42 +0000
Message-ID: <435318.patch.2d939791c60e@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/2d939791c60e2e737abf3ac7896582c554e0ce57
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dropped `sha256_generic` in https://github.com/torvalds/linux/commit/e96cb9507f2d8ba150d417dcd283204564945831

Quoting from upstream:

> sha256_blocks_generic() is moved from lib/crypto/sha256-generic.c into
  lib/crypto/sha256.c.  It's now a static function marked with
  __maybe_unused, so the compiler automatically eliminates it in any
  cases where it's not used.

Co-authored-by: dramforever <dramforever@live.com>
---
 nixos/modules/tasks/filesystems/btrfs.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 1c14b03a0a30..92d5ffd00d6f 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -82,7 +82,9 @@ in
         # Needed for mounting filesystems with new checksums
         "xxhash_generic"
         "blake2b_generic"
-        "sha256_generic" # Should be baked into our kernel, just to be sure
+
+        # `sha256` is always available, whereas `sha256_generic` is not available from 6.17 onwards
+        "sha256" # Should be baked into our kernel, just to be sure
       ];
 
       boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
