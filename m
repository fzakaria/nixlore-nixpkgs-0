From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: fix CVE-2026-22863
Date: Sat, 17 Jan 2026 12:38:03 +0000
Message-ID: <481012.patch.9fe92e6370a2@nixpkgs.nixlore.dev>
In-Reply-To: <481012@nixpkgs.nixlore.dev>
References: <481012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481012/commits/9fe92e6370a2513bf553b2075ea125d2d539a971
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport upstream fix to prevent cipher operations after finalize.
This fixes a vulnerability where node:crypto doesn't finalize cipher,
allowing infinite encryptions which could enable brute forcing attacks.

Upstream fix: https://github.com/denoland/deno/pull/31533
Security advisory: https://github.com/denoland/deno/security/advisories/GHSA-5379-f5hf-w38v
---
 pkgs/by-name/de/deno/package.nix              |   3 +
 ...ent-cipher-operations-after-finalize.patch | 193 ++++++++++++++++++
 2 files changed, 196 insertions(+)
 create mode 100644 pkgs/by-name/de/deno/patches/0005-fix-ext-node-prevent-cipher-operations-after-finalize.patch

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 58884dd9b516..8c8f35d1000e 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -53,6 +53,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./patches/0002-tests-replace-hardcoded-paths.patch
     ./patches/0003-tests-linux-no-chown.patch
     ./patches/0004-tests-darwin-fixes.patch
+    # CVE-2026-22863: prevent cipher operations after finalize
+    # https://github.com/denoland/deno/security/advisories/GHSA-5379-f5hf-w38v
+    ./patches/0005-fix-ext-node-prevent-cipher-operations-after-finalize.patch
   ];
   postPatch = ''
     # Use patched nixpkgs libffi in order to fix https://github.com/libffi/libffi/pull/857
diff --git a/pkgs/by-name/de/deno/patches/0005-fix-ext-node-prevent-cipher-operations-after-finalize.patch b/pkgs/by-name/de/deno/patches/0005-fix-ext-node-prevent-cipher-operations-after-finalize.patch
new file mode 100644
index 000000000000..6dbfffaee572
--- /dev/null
+++ b/pkgs/by-name/de/deno/patches/0005-fix-ext-node-prevent-cipher-operations-after-finalize.patch
@@ -0,0 +1,193 @@
+From 446c4c8d36b9b9d3a8eccbb1486ac6e644aed930 Mon Sep 17 00:00:00 2001
+From: Divy <dj.srivastava23@gmail.com>
+Date: Tue, 9 Dec 2025 16:03:37 +0530
+Subject: [PATCH] fix(ext/node): prevent cipher operations after finalize
+ (#31533)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Throw a state error for operations if the cipher is already finalized.
+
+(cherry picked from commit 0bc213b15b819597d935be6cb04cec03659d146b)
+Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
+---
+ ext/node/polyfills/internal/crypto/cipher.ts | 25 ++++++++
+ tests/unit_node/crypto/crypto_cipher_test.ts | 63 ++++++++++++++++++++
+ 2 files changed, 88 insertions(+)
+
+diff --git a/ext/node/polyfills/internal/crypto/cipher.ts b/ext/node/polyfills/internal/crypto/cipher.ts
+index d4c790706..ac2a32118 100644
+--- a/ext/node/polyfills/internal/crypto/cipher.ts
++++ b/ext/node/polyfills/internal/crypto/cipher.ts
+@@ -184,6 +184,8 @@ export class Cipheriv extends Transform implements Cipher {
+ 
+   #autoPadding = true;
+ 
++  #finalized = false;
++
+   constructor(
+     cipher: string,
+     key: CipherKey,
+@@ -213,12 +215,17 @@ export class Cipheriv extends Transform implements Cipher {
+   }
+ 
+   final(encoding: string = getDefaultEncoding()): Buffer | string {
++    if (this.#finalized) {
++      throw new ERR_CRYPTO_INVALID_STATE("final");
++    }
++
+     this.#lazyInitDecoder(encoding);
+ 
+     const buf = new FastBuffer(16);
+     if (this.#cache.cache.byteLength == 0) {
+       const maybeTag = op_node_cipheriv_take(this.#context);
+       if (maybeTag) this.#authTag = Buffer.from(maybeTag);
++      this.#finalized = true;
+       return encoding === "buffer" ? Buffer.from([]) : "";
+     }
+ 
+@@ -233,9 +240,11 @@ export class Cipheriv extends Transform implements Cipher {
+     );
+     if (maybeTag) {
+       this.#authTag = Buffer.from(maybeTag);
++      this.#finalized = true;
+       return encoding === "buffer" ? Buffer.from([]) : "";
+     }
+ 
++    this.#finalized = true;
+     if (encoding !== "buffer") {
+       return this.#decoder!.end(buf);
+     }
+@@ -270,6 +279,10 @@ export class Cipheriv extends Transform implements Cipher {
+     inputEncoding?: Encoding,
+     outputEncoding: Encoding = getDefaultEncoding(),
+   ): Buffer | string {
++    if (this.#finalized) {
++      throw new ERR_CRYPTO_INVALID_STATE("update");
++    }
++
+     // TODO(kt3k): throw ERR_INVALID_ARG_TYPE if data is not string, Buffer, or ArrayBufferView
+     let buf = data;
+     if (typeof data === "string") {
+@@ -391,6 +404,8 @@ export class Decipheriv extends Transform implements Cipher {
+ 
+   #authTag?: BinaryLike;
+ 
++  #finalized = false;
++
+   constructor(
+     cipher: string,
+     key: CipherKey,
+@@ -427,6 +442,10 @@ export class Decipheriv extends Transform implements Cipher {
+   }
+ 
+   final(encoding: string = getDefaultEncoding()): Buffer | string {
++    if (this.#finalized) {
++      throw new ERR_CRYPTO_INVALID_STATE("final");
++    }
++
+     this.#lazyInitDecoder(encoding);
+ 
+     let buf = new FastBuffer(16);
+@@ -439,6 +458,7 @@ export class Decipheriv extends Transform implements Cipher {
+     );
+ 
+     if (!this.#needsBlockCache || this.#cache.cache.byteLength === 0) {
++      this.#finalized = true;
+       return encoding === "buffer" ? Buffer.from([]) : "";
+     }
+     if (this.#cache.cache.byteLength != 16) {
+@@ -446,6 +466,7 @@ export class Decipheriv extends Transform implements Cipher {
+     }
+ 
+     buf = buf.subarray(0, 16 - buf.at(-1)); // Padded in Pkcs7 mode
++    this.#finalized = true;
+     if (encoding !== "buffer") {
+       return this.#decoder!.end(buf);
+     }
+@@ -480,6 +501,10 @@ export class Decipheriv extends Transform implements Cipher {
+     inputEncoding?: Encoding,
+     outputEncoding: Encoding = getDefaultEncoding(),
+   ): Buffer | string {
++    if (this.#finalized) {
++      throw new ERR_CRYPTO_INVALID_STATE("update");
++    }
++
+     // TODO(kt3k): throw ERR_INVALID_ARG_TYPE if data is not string, Buffer, or ArrayBufferView
+     let buf = data;
+     if (typeof data === "string") {
+diff --git a/tests/unit_node/crypto/crypto_cipher_test.ts b/tests/unit_node/crypto/crypto_cipher_test.ts
+index 4d96a11d8..a15032dea 100644
+--- a/tests/unit_node/crypto/crypto_cipher_test.ts
++++ b/tests/unit_node/crypto/crypto_cipher_test.ts
+@@ -569,3 +569,66 @@ Deno.test({
+     assertEquals(decryptedText, text);
+   },
+ });
++
++
++Deno.test({
++  name: "createCipheriv - cipher lockdown after final()",
++  fn() {
++    const key = crypto.randomBytes(32);
++    const iv = crypto.randomBytes(16);
++    const cipher = crypto.createCipheriv("aes-256-cbc", key, iv);
++
++    // Call final() to lock down the cipher
++    cipher.final();
++
++    assertThrows(
++      () => {
++        cipher.update("test data");
++      },
++      Error,
++      "Invalid state for operation update",
++    );
++
++    assertThrows(
++      () => {
++        cipher.final();
++      },
++      Error,
++      "Invalid state for operation final",
++    );
++  },
++});
++
++Deno.test({
++  name: "createDecipheriv - decipher lockdown after final()",
++  fn() {
++    const key = crypto.randomBytes(32);
++    const iv = crypto.randomBytes(16);
++
++    const cipher = crypto.createCipheriv("aes-256-cbc", key, iv);
++    const encrypted = Buffer.concat([
++      cipher.update("test data"),
++      cipher.final(),
++    ]);
++
++    const decipher = crypto.createDecipheriv("aes-256-cbc", key, iv);
++    decipher.update(encrypted);
++    decipher.final();
++
++    assertThrows(
++      () => {
++        decipher.update(encrypted);
++      },
++      Error,
++      "Invalid state for operation update",
++    );
++
++    assertThrows(
++      () => {
++        decipher.final();
++      },
++      Error,
++      "Invalid state for operation final",
++    );
++  },
++});
+-- 
+2.52.0
+
