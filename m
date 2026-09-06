From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/incus/virtual-machine: increase inodes
Date: Sun, 06 Sep 2026 16:47:54 +0000
Message-ID: <560600.patch.03ff1ca01f56@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600/commits/03ff1ca01f5631f1722334978ba3df3d736b81a9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default is 16KiB/inode, so set to 8KiB/inode.

Assisted-By: OpenAI Codex GPT-5.6 Terra
---
 nixos/modules/virtualisation/incus-virtual-machine.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/virtualisation/incus-virtual-machine.nix b/nixos/modules/virtualisation/incus-virtual-machine.nix
index f8219d5b8813..53d5c743ae5f 100644
--- a/nixos/modules/virtualisation/incus-virtual-machine.nix
+++ b/nixos/modules/virtualisation/incus-virtual-machine.nix
@@ -44,6 +44,10 @@ in
       version = null;
       sectorSize = 512;
       compression.enable = false;
+      mkfsOptions.ext4 = [
+        "-i"
+        "8192"
+      ];
       partitions = {
         esp = {
           contents = {
