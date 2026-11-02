From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixos/tests/ec2-nixops: drop the xvda udev rules
Date: Mon, 02 Nov 2026 17:25:20 +0000
Message-ID: <582325.patch.e763bbf3bdec@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325/commits/e763bbf3bdeccf03bf57fa1c1be4c601269abb8f
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

growpart finds the root partition by label, so the rules did nothing.
udevadm verify also rejects their unquoted values, so the test no longer
built.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/tests/ec2.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index 1a84033ffed5..7845ebe3b85e 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -18,16 +18,6 @@ let
         ../modules/testing/test-instrumentation.nix
         ../modules/profiles/qemu-guest.nix
         {
-          # Hack to make the partition resizing work in QEMU.
-          boot.initrd.services.udev.rules = ''
-            KERNEL==vda, SYMLINK+=xvda
-            KERNEL==vda1, SYMLINK+=xvda1
-          '';
-          services.udev.extraRules = ''
-            KERNEL==vda, SYMLINK+=xvda
-            KERNEL==vda1, SYMLINK+=xvda1
-          '';
-
           amazonImage.format = "qcow2";
 
           # In a NixOS test the serial console is occupied by the "backdoor"
