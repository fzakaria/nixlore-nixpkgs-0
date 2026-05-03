From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles/base: add explicit support for ext filesystems
Date: Sun, 03 May 2026 13:20:18 +0000
Message-ID: <516107.patch.1c3eaed6b1d5@nixpkgs.nixlore.dev>
In-Reply-To: <516107@nixpkgs.nixlore.dev>
References: <516107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516107/commits/1c3eaed6b1d5d3399ee7a6f6d273011040bd25b3
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ext filesystems are only supported unconditionally if the systemd initrd
is NOT used. Since the systemd initrd was recently enabled by default,
the default ISO image configuration is now missing support for ext
filesystems, which means that one cannot e.g. boot into a live ISO image
and run `fsck.ext4`.

This commit adds ext2, ext3 and ext4 as explicitly supported file
systems in the base profile, which ensures that the associated tools are
always available.
---
 nixos/modules/profiles/base.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index fffc53c8e551..b7dd6477984e 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -53,6 +53,9 @@
   # Include support for various filesystems and tools to create / manipulate them.
   boot.supportedFilesystems = lib.mkMerge [
     [
+      "ext2"
+      "ext3"
+      "ext4"
       "btrfs"
       "cifs"
       "f2fs"
