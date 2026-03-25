From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: exclude aes_generic module for kernel >=7.0
Date: Wed, 25 Mar 2026 02:35:34 +0000
Message-ID: <501802.rc2985383373@nixpkgs.nixlore.dev>
In-Reply-To: <501802.rc2984962225@nixpkgs.nixlore.dev>
References: <501802@nixpkgs.nixlore.dev> <501802.rc2984962225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501802#discussion_r2985383373
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1138,7 +1148,9 @@ in
>        "dm_mod"
>        "dm_crypt"
>      ]
> -    ++ luks.cryptoModules
> +    ++ (builtins.filter (
> +      x: (versionOlder kernelPackages.kernel.version "7.0") || x != "aes_generic"

I mean something like this:

```diff
diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index e925a1e7d2d0..f816e2f39bb0 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -633,23 +633,27 @@ in
 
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
+        ++ lib.optionals (lib.versionOlder kernelPackages.kernel.version "7.0") [
+          "aes_generic"
+        ]
+      '';
       description = ''
         A list of cryptographic kernel modules needed to decrypt the root device(s).
         The default includes all common modules.
@@ -1126,6 +1130,26 @@ in
       }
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
+    ++ lib.optionals (lib.versionOlder kernelPackages.kernel.version "7.0") [
+      "aes_generic"
+    ];
+
     # actually, sbp2 driver is the one enabling the DMA attack, but this needs to be tested
     boot.blacklistedKernelModules = optionals luks.mitigateDMAAttacks [
       "firewire_ohci"
```
