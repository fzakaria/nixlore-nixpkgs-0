From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: Fix building with Lua
Date: Thu, 09 Jul 2026 14:49:03 +0000
Message-ID: <539913.c4926337423@nixpkgs.nixlore.dev>
In-Reply-To: <539913@nixpkgs.nixlore.dev>
References: <539913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539913#issuecomment-4926337423
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result (run on community builder)

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539913`
Commit: `46911f50942dac5efbd0b3c9e8d0c96e60646888`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- dovecot (dovecot_2_4)
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- dovecot_pigeonhole_0_5

  :white_check_mark: 6 packages built:

- lua51Packages.json
- luaPackages.json (lua52Packages.json)
- lua53Packages.json
- lua54Packages.json
- lua55Packages.json
- luajitPackages.json

---

dovecot
<pre>  CC       ostream-openssl.lo
  CC       iostream-ssl.lo
  CC       iostream-ssl-context-cache.lo
  CC       iostream-ssl-test.lo
  CC       ssl-settings.lo
  CCLD     libssl_iostream_openssl.la
  CCLD     libssl_iostream.la
  CCLD     test-iostream-ssl

libtool: warning: Linking the executable test-iostream-ssl against the loadable module
libtool: warning: libssl_iostream_openssl.so is not portable!
ld: can&#x27;t link with bundle (MH_BUNDLE) only dylibs (MH_DYLIB) file &#x27;./.libs/libssl_iostream_openssl.so&#x27; for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:871: test-iostream-ssl] Error 1
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-12617-4006998806/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:618: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-12617-4006998806/source/src&#x27;
make[1]: *** [Makefile:750: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-12617-4006998806/source&#x27;
make: *** [Makefile:592: all] Error 2</pre>

dovecot_2_3
<pre>libtool: link: ar cr .libs/libssl_iostream.a .libs/iostream-ssl.o .libs/iostream-ssl-context-cache.o .libs/iostream-ssl-test.o
libtool: link: ranlib .libs/libssl_iostream.a
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libssl_iostream.la&quot; &amp;&amp; ln -s &quot;../libssl_iostream.la&quot; &quot;libssl_iostream.la&quot; )
libtool: link: ar cr .libs/libssl_iostream_openssl.a  dovecot-openssl-common.o iostream-openssl.o iostream-openssl-common.o iostream-openssl-context.o istream-openssl.o ostream-openssl.o
libtool: link: ranlib .libs/libssl_iostream_openssl.a
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libssl_iostream_openssl.la&quot; &amp;&amp; ln -s &quot;../libssl_iostream_openssl.la&quot; &quot;libssl_iostream_openssl.la&quot; )
/nix/store/5vmd3cqj6skjajg0yj9jl8dsddwp0700-bash-5.3p9/bin/bash ../../libtool  --tag=CC   --mode=link clang -std=gnu23  -std=gnu99 -g -O2 -fstack-protector-strong -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -W -Wmissing-prototypes -Wmissing-declarations -Wpointer-arith -Wchar-subscripts -Wformat=2 -Wbad-function-cast -Wno-duplicate-decl-specifier -Wstrict-aliasing=2 -I/nix/store/2ya34x8wxcvk59317dwnwgkj78m9fn70-openssl-3.6.3-dev/include      -o test-iostream-ssl test-iostream-ssl.o libssl_iostream_openssl.la libssl_iostream.la ../lib-test/libtest.la ../lib/liblib.la -L/nix/store/19igb66zdd99ky5if9fwbg166zm74anw-openssl-3.6.3/lib -lssl -lcrypto

libtool: warning: Linking the executable test-iostream-ssl against the loadable module
libtool: warning: libssl_iostream_openssl.so is not portable!
libtool: link: clang -std=gnu23 -std=gnu99 -g -O2 -fstack-protector-strong -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -W -Wmissing-prototypes -Wmissing-declarations -Wpointer-arith -Wchar-subscripts -Wformat=2 -Wbad-function-cast -Wno-duplicate-decl-specifier -Wstrict-aliasing=2 -I/nix/store/2ya34x8wxcvk59317dwnwgkj78m9fn70-openssl-3.6.3-dev/include -o .libs/test-iostream-ssl test-iostream-ssl.o  ./.libs/libssl_iostream_openssl.so -L/nix/store/19igb66zdd99ky5if9fwbg166zm74anw-openssl-3.6.3/lib ./.libs/libssl_iostream.a ../lib-test/.libs/libtest.a ../lib/.libs/liblib.a -lssl -lcrypto
ld: can&#x27;t link with bundle (MH_BUNDLE) only dylibs (MH_DYLIB) file &#x27;./.libs/libssl_iostream_openssl.so&#x27; for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:653: test-iostream-ssl] Error 1
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-12617-4006998801/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:581: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-12617-4006998801/source/src&#x27;
make[1]: *** [Makefile:712: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-12617-4006998801/source&#x27;
make: *** [Makefile:556: all] Error 2</pre>
