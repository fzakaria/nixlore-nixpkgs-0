From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] wolfssl: drop
Date: Sat, 28 Mar 2026 19:28:29 +0000
Message-ID: <504471.patch.6fd28ab3b0ed@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471/commits/6fd28ab3b0ede0c39ee6b5592163662266128d30
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wolfssl/package.nix | 135 ----------------------------
 pkgs/top-level/aliases.nix          |   1 +
 2 files changed, 1 insertion(+), 135 deletions(-)
 delete mode 100644 pkgs/by-name/wo/wolfssl/package.nix

diff --git a/pkgs/by-name/wo/wolfssl/package.nix b/pkgs/by-name/wo/wolfssl/package.nix
deleted file mode 100644
index 6cde924b81f7..000000000000
--- a/pkgs/by-name/wo/wolfssl/package.nix
+++ /dev/null
@@ -1,135 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  util-linux,
-  openssl,
-  cacert,
-  # The primary --enable-XXX variant. 'all' enables most features, but causes build-errors for some software,
-  # requiring to build a special variant for that software. Example: 'haproxy'
-  variant ? "all",
-  extraConfigureFlags ? [ ],
-  enableJni ? false,
-  enableARMCryptoExtensions ?
-    stdenv.hostPlatform.isAarch64
-    && ((builtins.match "^.*\\+crypto.*$" stdenv.hostPlatform.gcc.arch) != null),
-  enableLto ? !(stdenv.hostPlatform.isStatic || stdenv.cc.isClang),
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wolfssl-${variant}";
-  version = "5.9.1";
-
-  src = fetchFromGitHub {
-    owner = "wolfSSL";
-    repo = "wolfssl";
-    tag = "v${finalAttrs.version}-stable";
-    hash = "sha256-FyEb94hsO2BaTEi1CJRfCsUiT1xyWCzu7Uys81g2CBE=";
-  };
-
-  postPatch = ''
-    patchShebangs ./scripts
-    # ensure test detects musl-based systems too
-    substituteInPlace scripts/ocsp-stapling2.test \
-      --replace '"linux-gnu"' '"linux-"'
-  ''
-  + lib.optionalString enableJni ''
-    # Some tests fail when JNI is enabled
-    sed -i '/TEST_DECL(test_wolfSSL_Tls13_ECH)/d;
-            /TEST_DECL(test_wolfSSL_Tls13_ECH_HRR)/d;
-            /TEST_DECL(test_TLSX_CA_NAMES_bad_extension)/d' tests/api.c
-    sed -i '/quic/d' tests/include.am
-    sed -i '/WOLFSSL_QUIC/,/#endif/d' tests/unit.c
-  '';
-
-  configureFlags = [
-    "--enable-${variant}"
-    "--enable-reproducible-build"
-  ]
-  ++ lib.optionals (variant == "all") [
-    # Extra feature flags to add while building the 'all' variant.
-    # Since they conflict while building other variants, only specify them for this one.
-    "--enable-pkcs11"
-    "--enable-writedup"
-    "--enable-base64encode"
-  ]
-  ++ [
-    # We're not on tiny embedded machines.
-    # Increase TLS session cache from 33 sessions to 20k.
-    "--enable-bigcache"
-
-    # Use WolfSSL's Single Precision Math with timing-resistant cryptography.
-    "--enable-sp=yes${
-      lib.optionalString (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch) ",asm"
-    }"
-    "--enable-sp-math-all"
-    "--enable-harden"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isx86_64) [
-    # Enable AVX/AVX2/AES-NI instructions, gated by runtime detection via CPUID.
-    "--enable-intelasm"
-    "--enable-aesni"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isAarch64) [
-    # No runtime detection under ARM and no platform function checks like for X86.
-    (if enableARMCryptoExtensions then "--enable-armasm=inline" else "--disable-armasm")
-  ]
-  ++ lib.optionals enableJni [
-    "--enable-jni"
-  ]
-  ++ extraConfigureFlags;
-
-  # Breaks tls13 tests on aarch64-darwin.
-  hardeningDisable = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    "zerocallusedregs"
-  ];
-
-  # LTO should help with the C implementations.
-  env.NIX_CFLAGS_COMPILE = lib.optionalString enableLto "-flto";
-  env.NIX_LDFLAGS_COMPILE = lib.optionalString enableLto "-flto";
-
-  # Don't attempt connections to external services in the test suite.
-  env.WOLFSSL_EXTERNAL_TEST = "0";
-
-  outputs = [
-    "dev"
-    "doc"
-    "lib"
-    "out"
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    util-linux
-  ];
-
-  # FAILURES:
-  #    497: test_wolfSSL_EVP_PBE_scrypt
-  doCheck = !stdenv.hostPlatform.isLoongArch64;
-
-  nativeCheckInputs = [
-    openssl
-    cacert
-  ];
-
-  postInstall = ''
-    # fix recursive cycle:
-    # wolfssl-config points to dev, dev propagates bin
-    moveToOutput bin/wolfssl-config "$dev"
-    # moveToOutput also removes "$out" so recreate it
-    mkdir -p "$out"
-  '';
-
-  meta = {
-    description = "Small, fast, portable implementation of TLS/SSL for embedded devices";
-    mainProgram = "wolfssl-config";
-    homepage = "https://www.wolfssl.com/";
-    changelog = "https://github.com/wolfSSL/wolfssl/releases/tag/v${finalAttrs.version}-stable";
-    platforms = lib.platforms.all;
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      fab
-      vifino
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 421eee1720dc..286b5bc3c201 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2132,6 +2132,7 @@ mapAliases {
   wlroots_0_17 = throw "'wlroots_0_17' has been removed in favor of newer versions"; # Added 2026-03-07
   wlx-overlay-s = throw "'wlx-overlay-s' and 'wayvr-dashboard' have been merged into a single application. Please switch to 'wayvr'"; # Added 2026-01-09
   wmii_hg = throw "'wmii_hg' has been renamed to/replaced by 'wmii'"; # Converted to throw 2025-10-27
+  wolfssl = throw "'wolfssl' has been removed because it has an unclear licensing situation and no remaining users in Nixpkgs"; # Added 2026-04-03
   woof = throw "'woof' has been removed as it is broken and unmaintained upstream"; # Added 2025-09-04
   worldengine-cli = throw "'worldengine-cli' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   wpa_supplicant_ro_ssids = throw "'wpa_supplicant_ro_ssids' has been renamed to/replaced by 'wpa_supplicant'"; # Converted to throw 2025-10-27
