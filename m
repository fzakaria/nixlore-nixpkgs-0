From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Mon, 09 Feb 2026 15:34:28 +0000
Message-ID: <488676.c3872460695@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-3872460695
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488676 -p dovecot -p dovecot_2_3 -p dovecot_pigeonhole -p dovecot_pigeonhole_0_5 -p nixosTests.dovecot -p nixosTests.dovecot_2_3`
Commit: [`043cbe6bbdc21e86158de3823131ea2475ebca19`](https://github.com/NixOS/nixpkgs/commit/043cbe6bbdc21e86158de3823131ea2475ebca19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/043cbe6bbdc21e86158de3823131ea2475ebca19..pull/488676/head))
Merge: [`7891606944fc216149ea687fb0a7b4d953debc60`](https://github.com/NixOS/nixpkgs/commit/7891606944fc216149ea687fb0a7b4d953debc60)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/21830494351

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.dovecot
- nixosTests.dovecot_2_3

  :white_check_mark: 4 packages built:

- dovecot
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- nixosTests.dovecot
- nixosTests.dovecot_2_3

  :white_check_mark: 4 packages built:

- dovecot
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- dovecot
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5
- nixosTests.dovecot
- nixosTests.dovecot_2_3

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
make[3]: Leaving directory &#x27;/nix/build/nix-3749-3544572614/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:600: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-3749-3544572614/source/src&#x27;
make[1]: *** [Makefile:733: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-3749-3544572614/source&#x27;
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
make[3]: *** [Makefile:651: libssl_iostream_openssl.la] Error 1
make[3]: *** Waiting for unfinished jobs....
libtool: link: ar cr .libs/libssl_iostream.a .libs/iostream-ssl.o .libs/iostream-ssl-context-cache.o .libs/iostream-ssl-test.o
libtool: link: ranlib .libs/libssl_iostream.a
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libssl_iostream.la&quot; &amp;&amp; ln -s &quot;../libssl_iostream.la&quot; &quot;libssl_iostream.la&quot; )
make[3]: Leaving directory &#x27;/nix/build/nix-3749-3544572615/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:573: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-3749-3544572615/source/src&#x27;
make[1]: *** [Makefile:704: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-3749-3544572615/source&#x27;
make: *** [Makefile:548: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- dovecot
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5
- nixosTests.dovecot
- nixosTests.dovecot_2_3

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
make[3]: Leaving directory &#x27;/nix/build/nix-6401-1306802003/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:600: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-6401-1306802003/source/src&#x27;
make[1]: *** [Makefile:733: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-6401-1306802003/source&#x27;
make: *** [Makefile:575: all] Error 2</pre>

dovecot_2_3
<pre>  &quot;_t_strdup_printf&quot;, referenced from:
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
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libssl_iostream.la&quot; &amp;&amp; ln -s &quot;../libssl_iostream.la&quot; &quot;libssl_iostream.la&quot; )
make[3]: *** [Makefile:651: libssl_iostream_openssl.la] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory &#x27;/nix/build/nix-6401-1306802002/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:573: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-6401-1306802002/source/src&#x27;
make[1]: *** [Makefile:704: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-6401-1306802002/source&#x27;
make: *** [Makefile:548: all] Error 2</pre>
