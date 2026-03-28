From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsboat: 2.42 -> 2.43
Date: Sat, 28 Mar 2026 04:59:17 +0000
Message-ID: <503798.c4147054659@nixpkgs.nixlore.dev>
In-Reply-To: <503798@nixpkgs.nixlore.dev>
References: <503798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503798#issuecomment-4147054659
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin:
```
clang++ -std=c++17 -O2 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -I/private/tmp/nix-build-newsboat-2.43.drv-0/source/target/cxxbridge/ -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR='"/nix/store/kwd1qjzjd0kj6dalplc6s1pa7asw4s83-newsboat-2.43/share/locale"' -DCATCH_AMALGAMATED_CUSTOM_MAIN -I/nix/store/1kgr3m3cjkjccnpnrcgw2g0l8zx2vhqk-sqlite-3.51.2-dev/include -I/nix/store/2xrq7swcyjrvsbp5wk4qivwbzrqxasxr-curl-8.18.0-dev/include -I/nix/store/z67l0lim5plirgxwicfinhfaq9jsmzja-libxml2-2.15.1-dev/include/libxml2 -I/include -I/nix/store/p2cynb9z4pa39avpjls95df1ax6zzaiv-json-c-0.18-dev/include -I/nix/store/p2cynb9z4pa39avpjls95df1ax6zzaiv-json-c-0.18-dev/include/json-c -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/27isw1415xpv8j8nphr5xpzvh92w1cka-ncurses-6.6-dev/include/ncursesw -I/nix/store/27isw1415xpv8j8nphr5xpzvh92w1cka-ncurses-6.6-dev/include  -MD -MP -MF .deps/src/opmlurlreader.cpp -o src/opmlurlreader.o -c src/opmlurlreader.cpp
In file included from src/ocnewsapi.cpp:1:
In file included from include/ocnewsapi.h:5:
In file included from /nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/map:593:
In file included from /nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__memory/unique_ptr.h:25:
/nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__memory/compressed_pair.h:68:57: error: invalid application of 'sizeof' to a function type
   68 |                          is_reference<_ToPad>::value || sizeof(_ToPad) == __datasizeof_v<_ToPad>)>
      |                                                         ^~~~~~~~~~~~~~
```
Reported upstream: https://github.com/newsboat/newsboat/issues/3309
