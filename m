From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.armagetronad: use virtio-gpu for client VMs
Date: Tue, 07 Apr 2026 16:13:52 +0000
Message-ID: <507645.patch.14c100ffb498@nixpkgs.nixlore.dev>
In-Reply-To: <507645@nixpkgs.nixlore.dev>
References: <507645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507645/commits/14c100ffb498d7dfe082d4fd6bce7bc1e1e258cf
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/armagetronad.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/armagetronad.nix b/nixos/tests/armagetronad.nix
index 4e7833b3520b..13d4c11511a1 100644
--- a/nixos/tests/armagetronad.nix
+++ b/nixos/tests/armagetronad.nix
@@ -16,6 +16,7 @@ let
       ];
       hardware.graphics.enable = true;
       virtualisation.memorySize = 384;
+      virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
       environment = {
         systemPackages = [ pkgs.armagetronad ];
         variables.XAUTHORITY = "/home/${user}/.Xauthority";
