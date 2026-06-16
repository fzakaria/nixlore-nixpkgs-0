From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Tue, 16 Jun 2026 22:22:00 +0000
Message-ID: <487341.c4724125104@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#issuecomment-4724125104
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: builder for '/nix/store/zr2zgd4id28byyl4yi7lbd2fv9h72x8v-xdialdr-x86_64-unknown-linux-musl-0.1.0.drv' failed with exit code 2;
>        last 25 log lines:
>        >       |       ^~
>        > /nix/store/2z9yrr6bi5bdj0mzx1dxbi678qxypjv1-x86_64-unknown-linux-musl-gcc-15.2.0/include/c++/15.2.0/bits/stl_algobase.h:288:6: error: expected ';' before 'template'
>        >   288 |     }
>        >       |      ^
>        >       |      ;
>        > ......
>        >   301 |   template<typename _Tp, typename _Compare>
>        >       |   ~~~~~~~~
>        > /nix/store/2z9yrr6bi5bdj0mzx1dxbi678qxypjv1-x86_64-unknown-linux-musl-gcc-15.2.0/include/c++/15.2.0/bits/stl_algobase.h: In static member function 'static std::ptrdiff_t std::__lexicographical_compare<true>::__3way(const _Tp*, const _Tp*, const _Up*, const _Up*)':
>        > /build/source/src/../include/wine/windef.h:355:20: error: expected unqualified-id before '(' token [-Wtemplate-body]
>        >   355 | #define min(a,b)   (((a) < (b)) ? (a) : (b))
>        >       |                    ^
>        > In file included from /build/source/src/DIA2Dump/DIA2Dump.cpp:21:
>        > /build/source/src/DIA2Dump/Callback.h: In member function 'virtual ULONG CCallback::Release()':
>        > /build/source/src/DIA2Dump/Callback.h:18:13: warning: deleting object of polymorphic class type 'CCallback' which has non-virtual destructor might cause undefined behavior [-Wdelete-non-virtual-dtor]
>        >    18 |             delete this;
>        >       |             ^~~~~~~~~~~
>        > /build/source/src/DIA2Dump/objbase.c: In function 'CoCreateInstance':
>        > /build/source/src/DIA2Dump/objbase.c:24:13: warning: variable 'hresult' set but not used [-Wunused-but-set-variable]
>        >    24 |     HRESULT hresult =
>        >       |             ^~~~~~~
>        > make[2]: *** [src/CMakeFiles/dia2dump.dir/build.make:177: src/CMakeFiles/dia2dump.dir/DIA2Dump/DIA2Dump.cpp.o] Error 1
>        > make[2]: *** Waiting for unfinished jobs....
>        > make[1]: *** [CMakeFiles/Makefile2:109: src/CMakeFiles/dia2dump.dir/all] Error 2
>        > make: *** [Makefile:136: all] Error 2
>        For full logs, run:
>          nix log /nix/store/zr2zgd4id28byyl4yi7lbd2fv9h72x8v-xdialdr-x86_64-unknown-linux-musl-0.1.0.drv
> ```
>
> I ran into this issue as well when I was building the devel stuff, and I had to fix it by [patching xdia...](https://github.com/mborgerson/xdia/pull/73/changes/1383980a3f27abab253eeab2d7d3559d3c306a2a) We may want to just use the main branch instead of the released tag until I can yell at matt to run a release.

Given a release has not happened, can we just follow master to move this PR along? Is `xdia` the only thing blocking this PR at this point?
