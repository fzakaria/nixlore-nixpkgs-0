From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.dwl: fix on aarch64-linux
Date: Sun, 18 Jan 2026 03:08:48 +0000
Message-ID: <481214.patch.deb7171138ad@nixpkgs.nixlore.dev>
In-Reply-To: <481214@nixpkgs.nixlore.dev>
References: <481214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481214/commits/deb7171138ad053e1bdb7e1d2d68e563a1d83f3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. https://hydra.nixos.org/build/318572543/nixlog/1

(cherry picked from commit ee524f569d59ea0b6cec731b8b33abc9de0a3b70)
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
