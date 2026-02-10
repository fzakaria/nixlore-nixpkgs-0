From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Tue, 10 Feb 2026 11:40:38 +0000
Message-ID: <488676.c3877080477@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-3877080477
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488676`
Commit: [`e41996a6dae814c27fd5cce99770bd9e813e8fc3`](https://github.com/NixOS/nixpkgs/commit/e41996a6dae814c27fd5cce99770bd9e813e8fc3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e41996a6dae814c27fd5cce99770bd9e813e8fc3..pull/488676/head))
Merge: [`ea829e63490cd58a6d74687cdad18345b152c263`](https://github.com/NixOS/nixpkgs/commit/ea829e63490cd58a6d74687cdad18345b152c263)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/21821115196

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- dovecot
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- dovecot
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5
- nixpkgs-manual

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- dovecot
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-darwin`

dovecot
<pre>   79 | #  define memcpy(dest, src, n) i_memcpy(dest, src, n)
      |           ^
/nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_string.h:62:9: note: previous definition is here
   62 | #define memcpy(dest, ...) \
      |         ^
1 warning generated.
  CCLD     libssl_iostream.la
  CCLD     test-iostream-ssl

*** Warning: Linking the executable test-iostream-ssl against the loadable module
*** libssl_iostream_openssl.so is not portable!
ld: can&#x27;t link with bundle (MH_BUNDLE) only dylibs (MH_DYLIB) file &#x27;./.libs/libssl_iostream_openssl.so&#x27; for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:674: test-iostream-ssl] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-18228-3475553100/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:600: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-18228-3475553100/source/src&#x27;
make[1]: *** [Makefile:733: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-18228-3475553100/source&#x27;
make: *** [Makefile:575: all] Error 2</pre>

dovecot_2_3
<pre>      _openssl_iostream_handle_error in iostream-openssl.o
      _openssl_iostream_create in iostream-openssl.o
      _openssl_iostream_get_security_string in iostream-openssl.o
      _openssl_iostream_use_certificate in iostream-openssl.o
      _openssl_iostream_verify_client_cert in iostream-openssl.o
      _openssl_cert_match_name in iostream-openssl-common.o
      ...
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
libtool: link: ar cr .libs/libssl_iostream.a .libs/iostream-ssl.o .libs/iostream-ssl-context-cache.o .libs/iostream-ssl-test.o
make[3]: *** [Makefile:651: libssl_iostream_openssl.la] Error 1
make[3]: *** Waiting for unfinished jobs....
libtool: link: ranlib .libs/libssl_iostream.a
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libssl_iostream.la&quot; &amp;&amp; ln -s &quot;../libssl_iostream.la&quot; &quot;libssl_iostream.la&quot; )
make[3]: Leaving directory &#x27;/nix/build/nix-18228-3475553102/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:573: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-18228-3475553102/source/src&#x27;
make[1]: *** [Makefile:704: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-18228-3475553102/source&#x27;
make: *** [Makefile:548: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- dovecot
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

dovecot
<pre>   79 | #  define memcpy(dest, src, n) i_memcpy(dest, src, n)
      |           ^
/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_string.h:62:9: note: previous definition is here
   62 | #define memcpy(dest, ...) \
      |         ^
1 warning generated.
  CCLD     libssl_iostream.la
  CCLD     test-iostream-ssl

*** Warning: Linking the executable test-iostream-ssl against the loadable module
*** libssl_iostream_openssl.so is not portable!
ld: can&#x27;t link with bundle (MH_BUNDLE) only dylibs (MH_DYLIB) file &#x27;./.libs/libssl_iostream_openssl.so&#x27; for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:674: test-iostream-ssl] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-4398-3485367456/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:600: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-4398-3485367456/source/src&#x27;
make[1]: *** [Makefile:733: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4398-3485367456/source&#x27;
make: *** [Makefile:575: all] Error 2</pre>

dovecot_2_3
<pre>      _ssl_ctx_use_certificate_chain in iostream-openssl-context.o
  &quot;_t_strdup_printf&quot;, referenced from:
      _dovecot_openssl_common_global_set_engine in dovecot-openssl-common.o
      _openssl_iostream_handle_error in iostream-openssl.o
      _openssl_iostream_create in iostream-openssl.o
      _openssl_iostream_get_security_string in iostream-openssl.o
      _openssl_iostream_use_certificate in iostream-openssl.o
      _openssl_iostream_verify_client_cert in iostream-openssl.o
      _openssl_cert_match_name in iostream-openssl-common.o
      ...
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:651: libssl_iostream_openssl.la] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory &#x27;/nix/build/nix-4398-3485367457/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:573: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-4398-3485367457/source/src&#x27;
make[1]: *** [Makefile:704: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4398-3485367457/source&#x27;
make: *** [Makefile:548: all] Error 2</pre>
