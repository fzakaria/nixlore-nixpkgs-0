From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.dwl: fix on aarch64-linux
Date: Wed, 14 Jan 2026 18:34:41 +0000
Message-ID: <480110.patch.ee524f569d59@nixpkgs.nixlore.dev>
In-Reply-To: <480110@nixpkgs.nixlore.dev>
References: <480110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480110/commits/ee524f569d59ea0b6cec731b8b33abc9de0a3b70
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. https://hydra.nixos.org/build/318572543/nixlog/1
---
 nixos/tests/dwl.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/dwl.nix b/nixos/tests/dwl.nix
index 6398ebeba5cf..b46c0f98ee97 100644
--- a/nixos/tests/dwl.nix
+++ b/nixos/tests/dwl.nix
@@ -23,6 +23,9 @@
       services.displayManager.defaultSession = lib.mkForce "dwl";
 
       programs.dwl.enable = true;
+
+      # Need to switch to a different GPU driver than the default one (-vga std) so that dwl works on aarch64-linux
+      virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
     };
 
   testScript = ''
