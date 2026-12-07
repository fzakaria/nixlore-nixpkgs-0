From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/51] sequoia-wot: 0.15.0-unstable-2026-02-25 -> 0.15.4, use OpenSSL crypto backend
Date: Mon, 07 Dec 2026 22:58:00 +0000
Message-ID: <598990.patch.b2a0064d73b9@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/b2a0064d73b9fe19edb25ad213414f20d0bc919a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../se/sequoia-wot/openssl-backend.patch      | 249 ++++++++++++++++++
 pkgs/by-name/se/sequoia-wot/package.nix       |  28 +-
 2 files changed, 266 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/se/sequoia-wot/openssl-backend.patch

diff --git a/pkgs/by-name/se/sequoia-wot/openssl-backend.patch b/pkgs/by-name/se/sequoia-wot/openssl-backend.patch
new file mode 100644
index 000000000000..053001c9f13b
--- /dev/null
+++ b/pkgs/by-name/se/sequoia-wot/openssl-backend.patch
@@ -0,0 +1,249 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 4998b95..fd0f634 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -56,6 +56,16 @@ dependencies = [
+  "libc",
+ ]
+ 
++[[package]]
++name = "annotate-snippets"
++version = "0.11.5"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "710e8eae58854cdc1790fcb56cca04d712a17be849eeb81da2a724bf4bae2bc4"
++dependencies = [
++ "anstyle",
++ "unicode-width",
++]
++
+ [[package]]
+ name = "anstream"
+ version = "1.0.0"
+@@ -224,10 +234,13 @@ version = "0.72.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "993776b509cfb49c750f11b8f07a46fa23e0a1386ffc01fb1e7d343efc387895"
+ dependencies = [
++ "annotate-snippets",
+  "bitflags",
+  "cexpr",
+  "clang-sys",
+  "itertools 0.13.0",
++ "log",
++ "prettyplease",
+  "proc-macro2",
+  "quote",
+  "regex",
+@@ -722,6 +735,16 @@ dependencies = [
+  "rand_core 0.10.1",
+ ]
+ 
++[[package]]
++name = "ctor"
++version = "1.0.14"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "ea691ed9f36489d087419b8b2ba3ef27d89621380b4178c73e2445a379e4e0f4"
++dependencies = [
++ "link-section",
++ "linktime-proc-macro",
++]
++
+ [[package]]
+ name = "ctr"
+ version = "0.9.2"
+@@ -1060,7 +1083,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "e35d6e78f4cebb90e51d543db8fe41528851d6deeef6ef21ebd4bfdc1e784776"
+ dependencies = [
+  "libc",
+- "windows-sys 0.61.2",
++ "windows-sys 0.52.0",
+ ]
+ 
+ [[package]]
+@@ -1914,6 +1937,18 @@ dependencies = [
+  "vcpkg",
+ ]
+ 
++[[package]]
++name = "link-section"
++version = "0.19.4"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "4d9aae57673c1a235149777a74d152f3210ebd3e3b13346d2cdb6809e566bd3c"
++
++[[package]]
++name = "linktime-proc-macro"
++version = "0.2.3"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "7e57c38c1e860fd37c604281cdfb1dd2216977fd76a50f85ba2f388ef3219616"
++
+ [[package]]
+ name = "linux-raw-sys"
+ version = "0.12.1"
+@@ -2100,7 +2135,7 @@ version = "0.50.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "7957b9740744892f114936ab4a57b3f487491bbeafaf8083688b16841a4240e5"
+ dependencies = [
+- "windows-sys 0.61.2",
++ "windows-sys 0.59.0",
+ ]
+ 
+ [[package]]
+@@ -2218,12 +2253,38 @@ version = "0.2.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "7e036b411754132fd6b74e94b74e9a13c5cf606fa93d1885c35860d3060820b1"
+ 
++[[package]]
++name = "openssl-sys"
++version = "0.9.118"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "19c413d6ec9ebaf5e1c829d355cb3e9f783778d700f135be0921d52fce3c60ae"
++dependencies = [
++ "bindgen",
++ "cc",
++ "libc",
++ "pkg-config",
++ "vcpkg",
++]
++
+ [[package]]
+ name = "option-ext"
+ version = "0.2.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "04744f49eae99ab78e0d5c0b603ab218f515ea8cfe5a456d7629ad883a3b6e7d"
+ 
++[[package]]
++name = "ossl"
++version = "1.5.5"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "f65b494167306ab30c2e8e3b3913f8d14a496aa4199633316105bfc72e4023b3"
++dependencies = [
++ "bindgen",
++ "cfg-if",
++ "libc",
++ "openssl-sys",
++ "pkg-config",
++]
++
+ [[package]]
+ name = "p256"
+ version = "0.13.2"
+@@ -2454,6 +2515,16 @@ dependencies = [
+  "termtree",
+ ]
+ 
++[[package]]
++name = "prettyplease"
++version = "0.2.37"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "479ca8adacdd7ce8f1fb39ce9ecccbfe93a3f1344b3d0d97f20bc0196208f62b"
++dependencies = [
++ "proc-macro2",
++ "syn 2.0.119",
++]
++
+ [[package]]
+ name = "primeorder"
+ version = "0.13.6"
+@@ -2535,7 +2606,7 @@ dependencies = [
+  "once_cell",
+  "socket2",
+  "tracing",
+- "windows-sys 0.61.2",
++ "windows-sys 0.52.0",
+ ]
+ 
+ [[package]]
+@@ -2812,7 +2883,7 @@ dependencies = [
+  "errno",
+  "libc",
+  "linux-raw-sys",
+- "windows-sys 0.61.2",
++ "windows-sys 0.52.0",
+ ]
+ 
+ [[package]]
+@@ -2869,7 +2940,7 @@ dependencies = [
+  "security-framework",
+  "security-framework-sys",
+  "webpki-root-certs",
+- "windows-sys 0.61.2",
++ "windows-sys 0.52.0",
+ ]
+ 
+ [[package]]
+@@ -3025,6 +3096,7 @@ dependencies = [
+  "cbc",
+  "cfb-mode",
+  "cipher",
++ "ctor",
+  "cx448",
+  "des",
+  "digest 0.10.7",
+@@ -3051,6 +3123,8 @@ dependencies = [
+  "num-bigint-dig",
+  "num-integer",
+  "ocb3",
++ "openssl-sys",
++ "ossl",
+  "p256",
+  "p384",
+  "p521",
+@@ -3495,7 +3569,7 @@ dependencies = [
+  "getrandom 0.4.3",
+  "once_cell",
+  "rustix",
+- "windows-sys 0.61.2",
++ "windows-sys 0.52.0",
+ ]
+ 
+ [[package]]
+@@ -3504,7 +3578,7 @@ version = "1.2.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "d8c27177b12a6399ffc08b98f76f7c9a1f4fe9fc967c784c5a071fa8d93cf7e1"
+ dependencies = [
+- "windows-sys 0.61.2",
++ "windows-sys 0.59.0",
+ ]
+ 
+ [[package]]
+@@ -3514,7 +3588,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "230a1b821ccbd75b185820a1f1ff7b14d21da1e442e22c0863ea5f08771a8874"
+ dependencies = [
+  "rustix",
+- "windows-sys 0.61.2",
++ "windows-sys 0.59.0",
+ ]
+ 
+ [[package]]
+@@ -3739,6 +3813,12 @@ version = "1.0.27"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "a2c754d6c33795a1c324727428e5a7dedb5b06195f9890bdbcba760d3e246563"
+ 
++[[package]]
++name = "unicode-width"
++version = "0.2.3"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "ca718471876992059f251e33aafc334346ada08042b7661dd1fe313a9bced557"
++
+ [[package]]
+ name = "unicode-xid"
+ version = "0.2.6"
+@@ -4019,7 +4099,7 @@ version = "0.1.11"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "c2a7b1c03c876122aa43f3020e6c3c3ee5c05081c9a00739faf7503aeba10d22"
+ dependencies = [
+- "windows-sys 0.61.2",
++ "windows-sys 0.52.0",
+ ]
+ 
+ [[package]]
+diff --git a/lib/Cargo.toml b/lib/Cargo.toml
+index 487bd38..e450abb 100644
+--- a/lib/Cargo.toml
++++ b/lib/Cargo.toml
+@@ -53,3 +53,6 @@ workspace = true
+ [package.metadata.docs.rs]
+ # Enables a crypto backend for the docs.rs generation:
+ features = ["sequoia-openpgp/default"]
++
++[features]
++crypto-openssl = ["sequoia-openpgp/crypto-openssl"]
diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index a93d6d031ad5..d46f7eaf99d2 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitLab,
+  aws-lc,
   installShellFiles,
   pkg-config,
   nettle,
@@ -12,16 +13,19 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sequoia-wot";
-  version = "0.15.0-unstable-2026-02-25";
+  version = "0.15.4";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-wot";
-    rev = "47a8fe9fe42319cae7a1185a2370e2e07f7e2898";
-    hash = "sha256-yL5Rod35M+wWfK3Ido+EPtyRKsOqEYmUW7v17oF6iZs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-14OcJHxpNDhd4EPYL2vLShc7FDNTQAihH4VCNP5z32g=";
   };
 
-  cargoHash = "sha256-ykQbFoMH9+HILSlqhPuuW0xaNnUpXiSbhzQfNo66IKc=";
+  cargoHash = "sha256-zdDsl78uxhD3J+xaWTKEEeLduE02elywWJFPYWweVw0=";
+
+  # upstream has no crypto-openssl feature
+  cargoPatches = [ ./openssl-backend.patch ];
 
   nativeBuildInputs = [
     pkg-config
@@ -30,26 +34,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     sqlite
-  ]
-  ++ lib.optionals (!stdenv.targetPlatform.isWindows) [
+  ];
+
+  # dev-dependencies force crypto-nettle for tests
+  checkInputs = lib.optionals (!stdenv.targetPlatform.isWindows) [
     nettle
   ];
 
   buildFeatures = [
     # Upstream uses the sequoia-openpgp crate, which doesn't force you to use a
-    # specific crypto backend. As recommended by sequoia-openpgp's crate
-    # docs[1], upstream uses `target.'cfg(not(windows))'.dev-dependencies` to
-    # choose a different backend when the target platform is Windows or not. We
-    # propagate this logic here as well.
+    # specific crypto backend[1]. We use OpenSSL, which unlike Nettle supports
+    # post-quantum cryptography (RFC 9980), and CNG on Windows like upstream's
+    # `target.'cfg(windows)'.dev-dependencies`.
     #
     # [1]: https://crates.io/crates/sequoia-openpgp#user-content-intermediate-crate
     (
       if stdenv.targetPlatform.isWindows then
         "sequoia-openpgp/crypto-cng"
       else
-        "sequoia-openpgp/crypto-nettle"
+        "sequoia-openpgp/crypto-openssl"
     )
   ];
 
