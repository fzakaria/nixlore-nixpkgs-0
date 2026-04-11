From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/59] nixos/tests/boot-stage2: Explicitly disable systemd stage 1
Date: Sat, 11 Apr 2026 14:00:55 +0000
Message-ID: <508979.patch.1ea02ad83f12@nixpkgs.nixlore.dev>
In-Reply-To: <508979@nixpkgs.nixlore.dev>
References: <508979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508979/commits/1ea02ad83f1229cb630317895548c60ee0deee45
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/boot-stage2.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/boot-stage2.nix b/nixos/tests/boot-stage2.nix
index c2aa3730ed4b..08c00d46c6c6 100644
--- a/nixos/tests/boot-stage2.nix
+++ b/nixos/tests/boot-stage2.nix
@@ -54,6 +54,9 @@
 
       boot = {
         initrd = {
+          # TODO: Switch to systemd initrd
+          systemd.enable = false;
+
           # Format the upper Nix store.
           postDeviceCommands = ''
             ${pkgs.e2fsprogs}/bin/mkfs.ext4 /dev/vdb
