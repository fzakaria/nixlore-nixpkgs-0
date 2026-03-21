From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: exclude aes_generic module for kernel >=7.0
Date: Sat, 21 Mar 2026 00:27:26 +0000
Message-ID: <501802.patch.21f2ca90094c@nixpkgs.nixlore.dev>
In-Reply-To: <501802@nixpkgs.nixlore.dev>
References: <501802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501802/commits/21f2ca90094c79a03cbe01e02d859fd4c6b3ccff
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with kernel 7.0, the aes-generic module was replaced which allowed for it to be unified with the aes module. This excludes the aes-generic module for kernels from 7.0 onward. This was tested using nixosTests.luks modified to use linuxPackages_testing.
---
 nixos/modules/system/boot/luksroot.nix | 64 +++++++++++++++++++-------
 1 file changed, 47 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index e925a1e7d2d0..c8a3b75068b6 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -633,23 +633,25 @@ in
 
     boot.initrd.luks.cryptoModules = mkOption {
       type = types.listOf types.str;
-      default = [
-        "aes"
-        "aes_generic"
-        "blowfish"
-        "twofish"
-        "serpent"
-        "cbc"
-        "xts"
-        "lrw"
-        "sha1"
-        "sha256"
-        "sha512"
-        "af_alg"
-        "algif_skcipher"
-        "cryptd"
-        "input_leds" # for capslock LED on most keyboards in case decryption requires password
-      ];
+      defaultText = lib.literalExpression ''
+        [
+          "aes"
+          "blowfish"
+          "twofish"
+          "serpent"
+          "cbc"
+          "xts"
+          "lrw"
+          "sha1"
+          "sha256"
+          "sha512"
+          "af_alg"
+          "algif_skcipher"
+          "cryptd"
+          "input_leds" # for capslock LED on most keyboards in case decryption requires password
+        ]
+        ++ (lib.optional (lib.versionOlder config.boot.kernelPackages.kernel.version "7.0") "aes_generic");
+      '';
       description = ''
         A list of cryptographic kernel modules needed to decrypt the root device(s).
         The default includes all common modules.
@@ -1126,6 +1128,16 @@ in
       }
     ];
 
+    warnings =
+      optional
+        (
+          (versionAtLeast kernelPackages.kernel.version "7.0")
+          && (builtins.elem "aes_generic" luks.cryptoModules)
+        )
+        ''
+          boot.initrd.luks.cryptoModules: "aes_generic" is no longer provided in kernel versions >= 7.0. This will fail if provided in a future version.
+        '';
+
     # actually, sbp2 driver is the one enabling the DMA attack, but this needs to be tested
     boot.blacklistedKernelModules = optionals luks.mitigateDMAAttacks [
       "firewire_ohci"
@@ -1133,6 +1145,24 @@ in
       "firewire_sbp2"
     ];
 
+    boot.initrd.luks.cryptoModules = [
+      "aes"
+      "blowfish"
+      "twofish"
+      "serpent"
+      "cbc"
+      "xts"
+      "lrw"
+      "sha1"
+      "sha256"
+      "sha512"
+      "af_alg"
+      "algif_skcipher"
+      "cryptd"
+      "input_leds" # for capslock LED on most keyboards in case decryption requires password
+    ]
+    ++ (lib.optional (lib.versionOlder config.boot.kernelPackages.kernel.version "7.0") "aes_generic");
+
     # Some modules that may be needed for mounting anything ciphered
     boot.initrd.availableKernelModules = [
       "dm_mod"
