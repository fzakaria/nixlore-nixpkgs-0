From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.installer.{simpleUefiGrub,simpleUefiGrubSpecialisation}: Raise ESP size
Date: Tue, 13 Oct 2026 12:41:25 +0000
Message-ID: <573582.patch.58ae792d0287@nixpkgs.nixlore.dev>
In-Reply-To: <573582@nixpkgs.nixlore.dev>
References: <573582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573582/commits/58ae792d028749e5634f4b4601d886eb04cde977
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes both tests on aarch64-linux.
---
 nixos/tests/installer.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 6bc0ea255e52..13b06027c22f 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -909,9 +909,9 @@ let
     createPartitions = ''
       installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel gpt"
-          + " mkpart ESP fat32 1M 100MiB"  # /boot
+          + " mkpart ESP fat32 1M 256MiB"  # /boot
           + " set 1 boot on"
-          + " mkpart primary linux-swap 100MiB 1024MiB"
+          + " mkpart primary linux-swap 256MiB 1024MiB"
           + " mkpart primary ext4 1024MiB -1MiB",  # /
           "udevadm settle",
           "mkswap /dev/vda2 -L swap",
