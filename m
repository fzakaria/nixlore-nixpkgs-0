From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: Fix typo in consoles example
Date: Sun, 15 Feb 2026 18:08:36 +0000
Message-ID: <490771.patch.1ff213616d18@nixpkgs.nixlore.dev>
In-Reply-To: <490771@nixpkgs.nixlore.dev>
References: <490771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490771/commits/1ff213616d18c754a038f8a5b35133bc2260e1fb
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "console=" prefix is added later and should not be in here.
---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 5f001e05aa47..9a7766a5a28a 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -748,7 +748,7 @@ in
             ];
           in
           if cfg.graphics then consoles else reverseList consoles;
-        example = [ "console=tty1" ];
+        example = [ "tty1" ];
         description = ''
           The output console devices to pass to the kernel command line via the
           `console` parameter, the primary console is the last
