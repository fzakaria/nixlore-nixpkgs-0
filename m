From: "leander-ow" <leander.ostwald@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirtd: quote command substitution to fix ShellCheck warning (SC2046)
Date: Fri, 10 Oct 2025 09:38:43 +0000
Message-ID: <450627.patch.eb95c16e169c@nixpkgs.nixlore.dev>
In-Reply-To: <450627@nixpkgs.nixlore.dev>
References: <450627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450627/commits/eb95c16e169c98b71038bce0c04eaecc4ff256cb
X-GitHub-Login: leander-ow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index b4a5e1cebc49..b50b925f8213 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -480,11 +480,11 @@ in
         ln -s --force ${cfg.qemu.package}/bin/qemu-pr-helper /run/${dirName}/nix-helpers/
 
         # Symlink to OVMF firmware code and variable template images distributed with QEMU
-        cp -sfv $(
+        cp -sfv "$(
           ${pkgs.jq}/bin/jq -rs \
             '[.[] | .mapping.executable.filename, .mapping."nvram-template".filename] | unique | .[]' \
           ${cfg.qemu.package}/share/qemu/firmware/* \
-        ) /run/${dirName}/nix-ovmf
+        )" /run/${dirName}/nix-ovmf
 
         # Symlink hooks to /var/lib/libvirt
         ${concatStringsSep "\n" (
