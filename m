From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirtd: disable shellcheck false positive
Date: Fri, 10 Oct 2025 17:35:30 +0000
Message-ID: <450744.patch.28076435d80c@nixpkgs.nixlore.dev>
In-Reply-To: <450744@nixpkgs.nixlore.dev>
References: <450744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450744/commits/28076435d80ce1eb5e18f9484e19675eb80642a2
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The word splitting is really desired here. Actually a minor quoting issue
remains due to potential variable substitution and glob expansion, but with the
real qemu package this does not happen in practice.

Fixes: https://github.com/NixOS/nixpkgs/issues/449989
---
 nixos/modules/virtualisation/libvirtd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index b4a5e1cebc49..afd75254cff8 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -480,6 +480,7 @@ in
         ln -s --force ${cfg.qemu.package}/bin/qemu-pr-helper /run/${dirName}/nix-helpers/
 
         # Symlink to OVMF firmware code and variable template images distributed with QEMU
+        # shellcheck disable=SC2046
         cp -sfv $(
           ${pkgs.jq}/bin/jq -rs \
             '[.[] | .mapping.executable.filename, .mapping."nvram-template".filename] | unique | .[]' \
