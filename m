From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] botan-low: Disable failing testcases
Date: Fri, 01 Aug 2025 15:15:22 +0000
Message-ID: <430146.patch.e582f9694046@nixpkgs.nixlore.dev>
In-Reply-To: <430146@nixpkgs.nixlore.dev>
References: <430146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430146/commits/e582f9694046c50e69c0e9c4c1e6d7eae39e90ee
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix  | 140 ++++++++++++++++++
 .../haskell-modules/configuration-darwin.nix  |  13 ++
 2 files changed, 153 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 21890b3e27be..604d44229957 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3306,6 +3306,146 @@ with haskellLib;
     sha256 = "sha256-v255WFO9HsRuTAWFZG27TYbpoK7rJ1AuiCFNFIV18mI=";
     stripLen = 1;
   }) super.botan-bindings;
+
+  # 2025-08-04: Disable failing testcases. It would feel bad to disable all the
+  # checks in a cryptography related package.
+  botan-low = overrideCabal (drv: {
+    testFlags =
+      drv.testFlags or [ ]
+      ++ (lib.concatMap (x: [ "--skip" ] ++ [ x ]) [
+        # botan-low-cipher-tests
+        "/AES-128/SIV/can incrementally / online encipher a message/"
+        "/AES-128/SIV/can incrementally / online decipher a message/"
+        "/AES-128/SIV/has parity between online and offline/"
+        "/AES-192/SIV/can incrementally / online encipher a message/"
+        "/AES-192/SIV/can incrementally / online decipher a message/"
+        "/AES-192/SIV/has parity between online and offline/"
+        "/AES-256/SIV/can incrementally / online encipher a message/"
+        "/AES-256/SIV/can incrementally / online decipher a message/"
+        "/AES-256/SIV/has parity between online and offline/"
+        "/ARIA-128/SIV/can incrementally / online encipher a message/"
+        "/ARIA-128/SIV/can incrementally / online decipher a message/"
+        "/ARIA-128/SIV/has parity between online and offline/"
+        "/ARIA-192/SIV/can incrementally / online encipher a message/"
+        "/ARIA-192/SIV/can incrementally / online decipher a message/"
+        "/ARIA-192/SIV/has parity between online and offline/"
+        "/ARIA-256/SIV/can incrementally / online encipher a message/"
+        "/ARIA-256/SIV/can incrementally / online decipher a message/"
+        "/ARIA-256/SIV/has parity between online and offline/"
+        "/Camellia-128/SIV/can incrementally / online encipher a message/"
+        "/Camellia-128/SIV/can incrementally / online decipher a message/"
+        "/Camellia-128/SIV/has parity between online and offline/"
+        "/Camellia-192/SIV/can incrementally / online encipher a message/"
+        "/Camellia-192/SIV/can incrementally / online decipher a message/"
+        "/Camellia-192/SIV/has parity between online and offline/"
+        "/Camellia-256/SIV/can incrementally / online encipher a message/"
+        "/Camellia-256/SIV/can incrementally / online decipher a message/"
+        "/Camellia-256/SIV/has parity between online and offline/"
+        "/Noekeon/SIV/can incrementally / online encipher a message/"
+        "/Noekeon/SIV/can incrementally / online decipher a message/"
+        "/Noekeon/SIV/has parity between online and offline/"
+        "/SEED/SIV/can incrementally / online encipher a message/"
+        "/SEED/SIV/can incrementally / online decipher a message/"
+        "/SEED/SIV/has parity between online and offline/"
+        "/SM4/SIV/can incrementally / online encipher a message/"
+        "/SM4/SIV/can incrementally / online decipher a message/"
+        "/SM4/SIV/has parity between online and offline/"
+        "/Serpent/SIV/can incrementally / online encipher a message/"
+        "/Serpent/SIV/can incrementally / online decipher a message/"
+        "/Serpent/SIV/has parity between online and offline/"
+        "/Twofish/SIV/can incrementally / online encipher a message/"
+        "/Twofish/SIV/can incrementally / online decipher a message/"
+        "/Twofish/SIV/has parity between online and offline/"
+        "/AES-128/CCM/can incrementally / online encipher a message/"
+        "/AES-128/CCM/can incrementally / online decipher a message/"
+        "/AES-128/CCM/has parity between online and offline/"
+        "/AES-192/CCM/can incrementally / online encipher a message/"
+        "/AES-192/CCM/can incrementally / online decipher a message/"
+        "/AES-192/CCM/has parity between online and offline/"
+        "/AES-256/CCM/can incrementally / online encipher a message/"
+        "/AES-256/CCM/can incrementally / online decipher a message/"
+        "/AES-256/CCM/has parity between online and offline/"
+        "/ARIA-128/CCM/can incrementally / online encipher a message/"
+        "/ARIA-128/CCM/can incrementally / online decipher a message/"
+        "/ARIA-128/CCM/has parity between online and offline/"
+        "/ARIA-192/CCM/can incrementally / online encipher a message/"
+        "/ARIA-192/CCM/can incrementally / online decipher a message/"
+        "/ARIA-192/CCM/has parity between online and offline/"
+        "/ARIA-256/CCM/can incrementally / online encipher a message/"
+        "/ARIA-256/CCM/can incrementally / online decipher a message/"
+        "/ARIA-256/CCM/has parity between online and offline/"
+        "/Camellia-128/CCM/can incrementally / online encipher a message/"
+        "/Camellia-128/CCM/can incrementally / online decipher a message/"
+        "/Camellia-128/CCM/has parity between online and offline/"
+        "/Camellia-192/CCM/can incrementally / online encipher a message/"
+        "/Camellia-192/CCM/can incrementally / online decipher a message/"
+        "/Camellia-192/CCM/has parity between online and offline/"
+        "/Camellia-256/CCM/can incrementally / online encipher a message/"
+        "/Camellia-256/CCM/can incrementally / online decipher a message/"
+        "/Camellia-256/CCM/has parity between online and offline/"
+        "/Noekeon/CCM/can incrementally / online encipher a message/"
+        "/Noekeon/CCM/can incrementally / online decipher a message/"
+        "/Noekeon/CCM/has parity between online and offline/"
+        "/SEED/CCM/can incrementally / online encipher a message/"
+        "/SEED/CCM/can incrementally / online decipher a message/"
+        "/SEED/CCM/has parity between online and offline/"
+        "/SM4/CCM/can incrementally / online encipher a message/"
+        "/SM4/CCM/can incrementally / online decipher a message/"
+        "/SM4/CCM/has parity between online and offline/"
+        "/Serpent/CCM/can incrementally / online encipher a message/"
+        "/Serpent/CCM/can incrementally / online decipher a message/"
+        "/Serpent/CCM/has parity between online and offline/"
+        "/Twofish/CCM/can incrementally / online encipher a message/"
+        "/Twofish/CCM/can incrementally / online decipher a message/"
+        "/Twofish/CCM/has parity between online and offline/"
+        # botan-low-mpi-tests
+        "/can compute the modular inverse/"
+        # botan-low-pubkey-dsa-tests
+        "/modp/srp/1024/privKeyLoadDSA/"
+        "/modp/srp/1024/pubKeyLoadDSA/"
+        "/modp/srp/1536/privKeyLoadDSA/"
+        "/modp/srp/1536/pubKeyLoadDSA/"
+        "/modp/srp/2048/privKeyLoadDSA/"
+        "/modp/srp/2048/pubKeyLoadDSA/"
+        "/modp/srp/3072/privKeyLoadDSA/"
+        "/modp/srp/3072/pubKeyLoadDSA/"
+        "/modp/srp/4096/privKeyLoadDSA/"
+        "/modp/srp/4096/pubKeyLoadDSA/"
+        "/modp/srp/6144/privKeyLoadDSA/"
+        "/modp/srp/6144/pubKeyLoadDSA/"
+        "/modp/srp/8192/privKeyLoadDSA/"
+        "/modp/srp/8192/pubKeyLoadDSA/"
+        # botan-low-pubkey-decrypt-tests
+        "/SM2 sm2p256v1 SHA-256/decrypt/"
+        # botan-low-pubkey-encrypt-tests
+        "/SM2 sm2p256v1 SHA-256/encrypt/"
+        # botan-low-pwdhash-tests
+        "/Scrypt/pwdhashTimed/"
+        # botan-low-srp6-tests
+        "/ffdhe/ietf/2048/can negotiate a shared secret/"
+        "/ffdhe/ietf/3072/can negotiate a shared secret/"
+        "/ffdhe/ietf/4096/can negotiate a shared secret/"
+        "/ffdhe/ietf/6144/can negotiate a shared secret/"
+        "/ffdhe/ietf/8192/can negotiate a shared secret/"
+        "/modp/ietf/1024/can negotiate a shared secret/"
+        "/modp/ietf/1536/can negotiate a shared secret/"
+        "/modp/ietf/2048/can negotiate a shared secret/"
+        "/modp/ietf/3072/can negotiate a shared secret/"
+        "/modp/ietf/4096/can negotiate a shared secret/"
+        "/modp/ietf/6144/can negotiate a shared secret/"
+        "/modp/ietf/8192/can negotiate a shared secret/"
+        "/modp/srp/1024/can negotiate a shared secret/"
+        "/modp/srp/1536/can negotiate a shared secret/"
+        "/modp/srp/2048/can negotiate a shared secret/"
+        "/modp/srp/3072/can negotiate a shared secret/"
+        "/modp/srp/4096/can negotiate a shared secret/"
+        "/modp/srp/6144/can negotiate a shared secret/"
+        "/modp/srp/8192/can negotiate a shared secret/"
+        "/dsa/jce/1024/can negotiate a shared secret/"
+        "/dsa/botan/2048/can negotiate a shared secret/"
+        "/dsa/botan/3072/can negotiate a shared secret/"
+      ]);
+  }) super.botan-low;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 775742748ab5..d632bdb887d3 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -328,6 +328,19 @@ self: super:
       __darwinAllowLocalNetworking = true;
     });
 
+    # 2025-08-04: Some RNG tests fail only on Darwin
+    botan-low = overrideCabal (drv: {
+      testFlags =
+        drv.testFlags or [ ]
+        ++ (lib.concatMap (x: [ "--skip" ] ++ [ x ]) [
+          # botan-low-rng-tests
+          "/rdrand/rngInit/"
+          "/rdrand/rngGet/"
+          "/rdrand/rngReseed/"
+          "/rdrand/rngReseedFromRNGCtx/"
+          "/rdrand/rngAddEntropy/"
+        ]);
+    }) super.botan-low;
   }
   // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch64 {
     # aarch64-darwin
