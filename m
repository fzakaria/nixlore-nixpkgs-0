From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix mingw build
Date: Sun, 28 Jun 2026 15:50:09 +0000
Message-ID: <534407.c4826606253@nixpkgs.nixlore.dev>
In-Reply-To: <534407@nixpkgs.nixlore.dev>
References: <534407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534407#issuecomment-4826606253
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sqlite is still busted sadly:
> 
> ```
> > Created .tclenv.sh
>        > . ./.tclenv.sh || exit $?; x86_64-w64-mingw32-gcc  -O2  -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_ENABLE_UPDATE_DELETE_LIMIT -DSQLITE_THREADSAFE=0    -I. -I/build/sqlite-src-3510200/src -I/build/sqlite-src-3510200/ext/rtree -I/build/sqlite-src-3510200/ext/icu -I/build/sqlite-src-3510200/ext/fts3 -I/build/sqlite-src-3510200/ext/session -I/build/sqlite-src-3510200/ext/misc -DTCLSH -o tclsqlite-shell.o -c /build/sqlite-src-3510200/src/tclsqlite.c $TCL_INCLUDE_SPEC
>        > . ./.tclenv.sh || exit $?; x86_64-w64-mingw32-gcc  -O2  -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_ENABLE_UPDATE_DELETE_LIMIT -DSQLITE_THREADSAFE=0    -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -DNDEBUG -I. -I/build/sqlite-src-3510200/src -I/build/sqlite-src-3510200/ext/rtree -I/build/sqlite-src-3510200/ext/icu -I/build/sqlite-src-3510200/ext/fts3 -I/build/sqlite-src-3510200/ext/session -I/build/sqlite-src-3510200/ext/misc  -o tclsqlite3.exe tclsqlite-shell.o \
>        >   libsqlite3-0.dll $TCL_INCLUDE_SPEC $TCL_LIB_SPEC \
>        >      -Wl,-rpath,/nix/store/h34q5mvqij0f7ip27p70l277y2n92k7x-sqlite-x86_64-w64-mingw32-3.51.2/lib    -lz
>        > /nix/store/yay3fz91gbw2xhqjaw0qy07yja2av45c-x86_64-w64-mingw32-binutils-2.46/bin/x86_64-w64-mingw32-ld.bfd: tclsqlite-shell.o:tclsqlite.c:(.text+0x6623): undefined reference to `__imp_Sqlite3_Init'
>        > /nix/store/yay3fz91gbw2xhqjaw0qy07yja2av45c-x86_64-w64-mingw32-binutils-2.46/bin/x86_64-w64-mingw32-ld.bfd: tclsqlite-shell.o:tclsqlite.c:(.text+0x6673): undefined reference to `__imp_Sqlite3_Init'
>        > /nix/store/yay3fz91gbw2xhqjaw0qy07yja2av45c-x86_64-w64-mingw32-binutils-2.46/bin/x86_64-w64-mingw32-ld.bfd: tclsqlite-shell.o:tclsqlite.c:(.text+0x6683): undefined reference to `__imp_Sqlite3_Init'
>        > /nix/store/yay3fz91gbw2xhqjaw0qy07yja2av45c-x86_64-w64-mingw32-binutils-2.46/bin/x86_64-w64-mingw32-ld.bfd: tclsqlite-shell.o:tclsqlite.c:(.text+0x66d3): undefined reference to `__imp_Sqlite3_Init'
>        > /nix/store/yay3fz91gbw2xhqjaw0qy07yja2av45c-x86_64-w64-mingw32-binutils-2.46/bin/x86_64-w64-mingw32-ld.bfd: tclsqlite-shell.o:tclsqlite.c:(.text+0x66e3): undefined reference to `__imp_Sqlite3_Init'
>        > /nix/store/yay3fz91gbw2xhqjaw0qy07yja2av45c-x86_64-w64-mingw32-binutils-2.46/bin/x86_64-w64-mingw32-ld.bfd: tclsqlite-shell.o:tclsqlite.c:(.text.startup+0x7d): more undefined references to `__imp_Sqlite3_Init' follow
> ```
> 
> But it's further along, which is good...

Caused by TCL package or is this a sqlite tcl specific issue?
