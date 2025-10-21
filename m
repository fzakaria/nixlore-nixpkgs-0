From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] l8w8jwt: fix build with cmake4
Date: Tue, 21 Oct 2025 19:47:00 +0000
Message-ID: <454298.c3429266655@nixpkgs.nixlore.dev>
In-Reply-To: <454298@nixpkgs.nixlore.dev>
References: <454298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454298#issuecomment-3429266655
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454298`
Commit: [`bc32762810f1ec13a58c58c14f3137c38fd0e99d`](https://github.com/NixOS/nixpkgs/commit/bc32762810f1ec13a58c58c14f3137c38fd0e99d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc32762810f1ec13a58c58c14f3137c38fd0e99d..pull/454298/head))
Merge: [`41e1732373dfa6b053ab88f6ba95b32fd98b85c4`](https://github.com/NixOS/nixpkgs/commit/41e1732373dfa6b053ab88f6ba95b32fd98b85c4)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18695410337

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- l8w8jwt

---
### `aarch64-linux`

  :x: 1 package failed to build:

- l8w8jwt

---

Error logs: `aarch64-linux`

l8w8jwt
<pre>  235 |         r[i] = a[i] ^ b[i];
      |                       ~^~~
/build/source/lib/mbedtls/library/ctr_drbg.c: In function &#x27;ctr_drbg_update_internal&#x27;:
/build/source/lib/mbedtls/library/ctr_drbg.c:333:57: note: at offset 48 into object &#x27;data&#x27; of size [0, 48]
  333 |                                     const unsigned char data[MBEDTLS_CTR_DRBG_SEEDLEN])
      |                                     ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In function &#x27;mbedtls_xor&#x27;,
    inlined from &#x27;ctr_drbg_update_internal&#x27; at /build/source/lib/mbedtls/library/ctr_drbg.c:372:5:
/build/source/lib/mbedtls/library/common.h:235:14: error: array subscript 48 is outside array bounds of &#x27;unsigned char[48]&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Warray-bounds-Werror=array-bounds=8;;]
  235 |         r[i] = a[i] ^ b[i];
      |         ~~~~~^~~~~~~~~~~~~
/build/source/lib/mbedtls/library/ctr_drbg.c: In function &#x27;ctr_drbg_update_internal&#x27;:
/build/source/lib/mbedtls/library/ctr_drbg.c:335:19: note: at offset 48 into object &#x27;tmp&#x27; of size 48
  335 |     unsigned char tmp[MBEDTLS_CTR_DRBG_SEEDLEN];
      |                   ^~~
cc1: all warnings being treated as errors
make[2]: *** [mbedtls/library/CMakeFiles/mbedcrypto.dir/build.make:359: mbedtls/library/CMakeFiles/mbedcrypto.dir/ctr_drbg.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:466: mbedtls/library/CMakeFiles/mbedcrypto.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- l8w8jwt

---

Error logs: `x86_64-darwin`

l8w8jwt
<pre>   30 |     MBEDTLS_SSL_TLS1_3_LABEL(res_binder, &quot;res binder&quot;) \
      |                                          ^~~~~~~~~~~~
/nix/build/nix-26083-3226773098/source/lib/mbedtls/library/ssl_tls13_keys.c:44:5: error: initializer-string for character array is too long, array size is 7 but initializer has size 8 (including the null terminating character); did you mean to use the &#x27;nonstring&#x27; attribute? [-Werror,-Wunterminated-string-initialization]
   44 |     MBEDTLS_SSL_TLS1_3_LABEL_LIST
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-26083-3226773098/source/lib/mbedtls/library/ssl_tls13_keys.h:31:39: note: expanded from macro &#x27;MBEDTLS_SSL_TLS1_3_LABEL_LIST&#x27;
   31 |     MBEDTLS_SSL_TLS1_3_LABEL(derived, &quot;derived&quot;) \
      |                                       ^~~~~~~~~
/nix/build/nix-26083-3226773098/source/lib/mbedtls/library/ssl_tls13_keys.c:44:5: error: initializer-string for character array is too long, array size is 33 but initializer has size 34 (including the null terminating character); did you mean to use the &#x27;nonstring&#x27; attribute? [-Werror,-Wunterminated-string-initialization]
   44 |     MBEDTLS_SSL_TLS1_3_LABEL_LIST
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-26083-3226773098/source/lib/mbedtls/library/ssl_tls13_keys.h:32:41: note: expanded from macro &#x27;MBEDTLS_SSL_TLS1_3_LABEL_LIST&#x27;
   32 |     MBEDTLS_SSL_TLS1_3_LABEL(client_cv, &quot;TLS 1.3, client CertificateVerify&quot;) \
      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [mbedtls/library/CMakeFiles/mbedtls.dir/build.make:275: mbedtls/library/CMakeFiles/mbedtls.dir/ssl_tls13_keys.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:535: mbedtls/library/CMakeFiles/mbedtls.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- l8w8jwt

---

Error logs: `aarch64-darwin`

l8w8jwt
<pre>   30 |     MBEDTLS_SSL_TLS1_3_LABEL(res_binder, &quot;res binder&quot;) \
      |                                          ^~~~~~~~~~~~
/nix/build/nix-17178-1474829749/source/lib/mbedtls/library/ssl_tls13_keys.c:44:5: error: initializer-string for character array is too long, array size is 7 but initializer has size 8 (including the null terminating character); did you mean to use the &#x27;nonstring&#x27; attribute? [-Werror,-Wunterminated-string-initialization]
   44 |     MBEDTLS_SSL_TLS1_3_LABEL_LIST
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-17178-1474829749/source/lib/mbedtls/library/ssl_tls13_keys.h:31:39: note: expanded from macro &#x27;MBEDTLS_SSL_TLS1_3_LABEL_LIST&#x27;
   31 |     MBEDTLS_SSL_TLS1_3_LABEL(derived, &quot;derived&quot;) \
      |                                       ^~~~~~~~~
/nix/build/nix-17178-1474829749/source/lib/mbedtls/library/ssl_tls13_keys.c:44:5: error: initializer-string for character array is too long, array size is 33 but initializer has size 34 (including the null terminating character); did you mean to use the &#x27;nonstring&#x27; attribute? [-Werror,-Wunterminated-string-initialization]
   44 |     MBEDTLS_SSL_TLS1_3_LABEL_LIST
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-17178-1474829749/source/lib/mbedtls/library/ssl_tls13_keys.h:32:41: note: expanded from macro &#x27;MBEDTLS_SSL_TLS1_3_LABEL_LIST&#x27;
   32 |     MBEDTLS_SSL_TLS1_3_LABEL(client_cv, &quot;TLS 1.3, client CertificateVerify&quot;) \
      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [mbedtls/library/CMakeFiles/mbedtls.dir/build.make:275: mbedtls/library/CMakeFiles/mbedtls.dir/ssl_tls13_keys.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:535: mbedtls/library/CMakeFiles/mbedtls.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
