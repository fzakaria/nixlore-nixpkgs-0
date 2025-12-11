From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/luksroot: Remove explicit cryptd from boot.initrd.availableKernelModules
Date: Thu, 11 Dec 2025 01:48:18 +0000
Message-ID: <469779.patch.795d4cb09cc3@nixpkgs.nixlore.dev>
In-Reply-To: <469779@nixpkgs.nixlore.dev>
References: <469779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469779/commits/795d4cb09cc3ec6a8fbd93a9ff7a4ca2fbea279f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crytpd is a helper module which *may* be compiled based on architecture
and/or crypto algorithms which are supported (built) in the kernel.
Since not all kernels need cryptd to do LUKS-based encryption, move
cryptd to cryptoModules which can be configured based on the built
kernel.

(cherry picked from commit e7dca1c3c6d79d03a24fae289114db8d813d1138)
---
 nixos/modules/system/boot/luksroot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index e611d9040f8b..024dd856ea6c 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -647,6 +647,7 @@ in
         "sha512"
         "af_alg"
         "algif_skcipher"
+        "cryptd"
       ];
       description = ''
         A list of cryptographic kernel modules needed to decrypt the root device(s).
@@ -1135,7 +1136,6 @@ in
     boot.initrd.availableKernelModules = [
       "dm_mod"
       "dm_crypt"
-      "cryptd"
       "input_leds"
     ]
     ++ luks.cryptoModules
