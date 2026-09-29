From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luajit_openresty: add riscv64 support
Date: Tue, 29 Sep 2026 16:59:54 +0000
Message-ID: <567986.c5894837365@nixpkgs.nixlore.dev>
In-Reply-To: <567986@nixpkgs.nixlore.dev>
References: <567986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567986#issuecomment-5894837365
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> emiluaPlugins.qt6

Hi,

I think is not related because if you try commit before my change is same :
`nom-build -A emiluaPlugins.qt6 -I nixpkgs=https://github.com/liberodark/nixpkgs/archive/697b1ebce8caa2e081c4287dfe960fb1c227e361.tar.gz`

Also with my last commit :
```
nom-build -A emiluaPlugins.qt6 -I nixpkgs=https://github.com/liberodark/nixpkgs/archive/ea8f81c9f422027e2a832bf27ac1c7ecc3b7d4cb.tar.gz
┏━━━                               
┗━ ∑ Finished at 17:11:23 after 01s
/nix/store/n248gadwzqnwy6cz4xpm0y6x2lgmwg7p-emilua-qt6-1.2.2
```
Also have see :
```
┏━ 1 Errors: 
┃ error: Cannot build '/nix/store/4dk3qw3bwb9d9hfyymkacg0q97miivya-emilua-qt6-1.2.2.drv'.
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/7p2rhpdmrzvxddswvqq23pxyyycdfyff-emilua-qt6-1.2.2
┃        Last 25 log lines:
┃        >   987 |         assert(arguments2.size() >= arguments.size());
┃        >       |                ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
┃        > ../src/qt_loop.cpp:987:34: warning: comparison of integer expressions of different signedness: 'std::array<QMetaMethodArgument, 10>::size_type' {aka 'long unsigned int'} and 'qsi…
┃        >   987 |         assert(arguments2.size() >= arguments.size());
┃        >       |                ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
┃        > [55/57] Compiling C++ object libqt6_loop.so.p/meson-generated_bc2_qt_loop.cpp.o
┃        > ../src/qt_loop.cpp:2077: warning: ignoring '#pragma clang diagnostic' [-Wunknown-pragmas]
┃        >  2077 | #pragma clang diagnostic push
┃        > ../src/qt_loop.cpp:2078: warning: ignoring '#pragma clang diagnostic' [-Wunknown-pragmas]
┃        >  2078 | #pragma clang diagnostic ignored "-Wreturn-type-c-linkage"
┃        > ../src/qt_loop.cpp:2080: warning: ignoring '#pragma clang diagnostic' [-Wunknown-pragmas]
┃        >  2080 | #pragma clang diagnostic pop
┃        > In file included from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/cassert:46,
┃        >                  from /nix/store/7zhwdn0xgam1xrn9r7ihd7xv4m2h6d45-boost-1.91.0-dev/include/boost/function/function_template.hpp:20,
┃        >                  from /nix/store/7zhwdn0xgam1xrn9r7ihd7xv4m2h6d45-boost-1.91.0-dev/include/boost/function.hpp:16,
┃        >                  from /nix/store/7zhwdn0xgam1xrn9r7ihd7xv4m2h6d45-boost-1.91.0-dev/include/boost/scope_exit.hpp:17,
┃        >                  from libqt6_loop.so.p/bc2_qt_loop.cpp:32:
┃        > ../src/qt_loop.cpp: In lambda function:
┃        > ../src/qt_loop.cpp:987:34: warning: comparison of integer expressions of different signedness: 'std::array<QMetaMethodArgument, 10>::size_type' {aka 'long unsigned int'} and 'qsi…
┃        >   987 |         assert(arguments2.size() >= arguments.size());
┃        >       |                ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
┃        > ../src/qt_loop.cpp:987:34: warning: comparison of integer expressions of different signedness: 'std::array<QMetaMethodArgument, 10>::size_type' {aka 'long unsigned int'} and 'qsi…
┃        >   987 |         assert(arguments2.size() >= arguments.size());
┃        >       |                ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
┃        > ninja: build stopped: subcommand failed.
┃        For full logs, run:
┃          nix log /nix/store/4dk3qw3bwb9d9hfyymkacg0q97miivya-emilua-qt6-1.2.2.drv
```
Best Regards
