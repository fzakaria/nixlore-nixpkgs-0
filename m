From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: build with fts_flatcurve
Date: Wed, 29 Apr 2026 23:11:12 +0000
Message-ID: <510917.c4348171513@nixpkgs.nixlore.dev>
In-Reply-To: <510917@nixpkgs.nixlore.dev>
References: <510917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510917#issuecomment-4348171513
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you actually using Dovecot on Darwin?

Fails without xapian, too:

```
dovecot-aarch64-darwin> *** Warning: Linking the executable test-iostream-ssl against the loadable module
dovecot-aarch64-darwin> *** libssl_iostream_openssl.so is not portable!
dovecot-aarch64-darwin> ld: can't link with bundle (MH_BUNDLE) only dylibs (MH_DYLIB) file './.libs/libssl_iostream_openssl.so' for architecture arm64
dovecot-aarch64-darwin> clang: error: linker command failed with exit code 1 (use -v to see invocation)
dovecot-aarch64-darwin> make[3]: *** [Makefile:874: test-iostream-ssl] Error 1
dovecot-aarch64-darwin> make[3]: Leaving directory '/nix/var/nix/builds/nix-2074-3834569377/source/src/lib-ssl-iostream'
dovecot-aarch64-darwin> make[2]: *** [Makefile:612: all-recursive] Error 1
dovecot-aarch64-darwin> make[2]: Leaving directory '/nix/var/nix/builds/nix-2074-3834569377/source/src'
dovecot-aarch64-darwin> make[1]: *** [Makefile:742: all-recursive] Error 1
dovecot-aarch64-darwin> make[1]: Leaving directory '/nix/var/nix/builds/nix-2074-3834569377/source'
dovecot-aarch64-darwin> make: *** [Makefile:584: all] Error 2
```
