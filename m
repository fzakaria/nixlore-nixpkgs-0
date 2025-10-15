From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actionlint: 1.7.7 -> 1.7.8
Date: Wed, 15 Oct 2025 13:44:14 +0000
Message-ID: <451022.c3406523009@nixpkgs.nixlore.dev>
In-Reply-To: <451022@nixpkgs.nixlore.dev>
References: <451022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451022#issuecomment-3406523009
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails because `ronn` fails to build which fails because `ruby-nokogiri` fails to build:

```
error: builder for '/nix/store/l1zxzxnq2h7ixjwk53qiny0w6vksycig-ruby3.3-nokogiri-1.16.0.drv' failed with exit code 1;
       last 25 log lines:
       > current directory: /nix/store/plibr3n8ym9d4n3v9yzlr72wsslfqfrs-ruby3.3-nokogiri-1.16.0/lib/ruby/gems/3.3.0/gems/nokogiri-1.16.0/ext/nokogiri
       > make DESTDIR\= sitearchdir\=./.gem.20251015-61178-52qoup sitelibdir\=./.gem.20251015-61178-52qoup
       > compiling gumbo.c
       > In file included from gumbo.c:30:
       > In file included from ./nokogiri.h:77:
       > In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby.h:38:
       > In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/ruby.h:28:
       > In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/arithmetic.h:24:
       > In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/arithmetic/char.h:29:
       > /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/core/rstring.h:398:24: warning: default initialization of an object of type 'struct RString' with const member leaves the object uninitialized [-Wdefault-const-init-field-unsafe]
       >   398 |         struct RString retval;
       >       |                        ^
       > /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/core/rbasic.h:88:17: note: member 'klass' declared 'const' here
       >    88 |     const VALUE klass;
       >       |                 ^
       > gumbo.c:32:10: fatal error: 'nokogiri_gumbo.h' file not found
       >    32 | #include "nokogiri_gumbo.h"
       >       |          ^~~~~~~~~~~~~~~~~~
       > 1 warning and 1 error generated.
       > make: *** [Makefile:248: gumbo.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/plibr3n8ym9d4n3v9yzlr72wsslfqfrs-ruby3.3-nokogiri-1.16.0/lib/ruby/gems/3.3.0/gems/nokogiri-1.16.0 for inspection.
       > Results logged to /nix/store/plibr3n8ym9d4n3v9yzlr72wsslfqfrs-ruby3.3-nokogiri-1.16.0/lib/ruby/gems/3.3.0/extensions/arm64-darwin-24/3.3.0/nokogiri-1.16.0/gem_make.out
       For full logs, run 'nix log /nix/store/l1zxzxnq2h7ixjwk53qiny0w6vksycig-ruby3.3-nokogiri-1.16.0.drv'.
error: 1 dependencies of derivation '/nix/store/zl0mbv0xjcphz7pbn1d987pg6ap933mi-ruby3.3-ronn-ng-0.10.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/j8dxbp4i2ca52crrm44jcxhb8dalhx98-ronn-gems.drv' failed to build
error: 1 dependencies of derivation '/nix/store/385pmywpi4c352fz867navnr9zpcycsi-ronn-0.10.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2wmd329z4l5c2jmzzzhqhn7j0kai4aca-actionlint-1.7.8-go-modules.drv' failed to build
error: 2 dependencies of derivation '/nix/store/qizjp5qxj2qvn4y7jyp29v9k4ffv70bb-actionlint-1.7.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y2937i2gcpx97arsvx495r354qfai8aj-review-shell.drv' failed to build

```
