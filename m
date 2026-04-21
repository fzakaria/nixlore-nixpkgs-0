From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: Remove libsodium and libz transistive dependencies from bitcoin
Date: Tue, 21 Apr 2026 08:50:33 +0000
Message-ID: <474827.c4287175847@nixpkgs.nixlore.dev>
In-Reply-To: <474827@nixpkgs.nixlore.dev>
References: <474827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474827#issuecomment-4287175847
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nixpkgs-review on this PR yields a build failure:
```
--------- Impacted packages on 'x86_64-linux' ---------
5 packages updated:
basicswap bitcoin bitcoind blockstream-electrs nixpkgs-manual

error: Cannot build '/nix/store/k8l3knqapg2np2sv1rf7lickwj4hp6wp-sqlite-3.51.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/10rkzgg6svdk4yndyqn2m1w9iqm1kjfs-sqlite-3.51.2-doc
         /nix/store/8g74rvvzagyzw7sml9qclbajyac5pscg-sqlite-3.51.2-man
         /nix/store/gy5xkjrr9maachy5s2ppgnjsf2q7qply-sqlite-3.51.2-dev
         /nix/store/ia87l2in615v9yy2sc0ll1j67lqpi4sq-sqlite-3.51.2-bin
         /nix/store/v0qsb13w275f0fk5zphai6dsszgn848p-sqlite-3.51.2
         /nix/store/x54b02s3f4s1xmzaxzr0hd83z7f8sa6m-sqlite-3.51.2-debug
       Last 25 log lines:
       >      libsqlite3.so $TCL_INCLUDE_SPEC $TCL_LIB_SPEC \
       >         -Wl,-rpath,/nix/store/v0qsb13w275f0fk5zphai6dsszgn848p-sqlite-3.51.2/lib  -lm
       > echo 'package ifneeded sqlite3 3.51.2 [list load [file join $dir libsqlite3.51.2.so] Sqlite3]' > pkgIndex.tcl
       > . ./.tclenv.sh || exit $?; gcc -fPIC -O2 -g  -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_THREADSAFE=1    -I. -I/build/sqlite-src-3510200/src -I/build/sqlite-src-3510200/ext/rtree -I/build/sqlite-src-3510200/ext/icu -I/build/sqlite-src-3510200/ext/fts3 -I/build/sqlite-src-3510200/ext/session -I/build/sqlite-src-3510200/ext/misc -DUSE_TCL_STUBS=1 $TCL_INCLUDE_SPEC \
       >       -c /build/sqlite-src-3510200/src/tclsqlite.c
       > . ./.tclenv.sh || exit $?; \
       > gcc -fPIC -O2 -g  -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_THREADSAFE=1    -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -DNDEBUG -I. -I/build/sqlite-src-3510200/src -I/build/sqlite-src-3510200/ext/rtree -I/build/sqlite-src-3510200/ext/icu -I/build/sqlite-src-3510200/ext/fts3 -I/build/sqlite-src-3510200/ext/session -I/build/sqlite-src-3510200/ext/misc  -shared -o libsqlite3.51.2.so tclsqlite.o \
       >     $TCL_INCLUDE_SPEC $TCL_STUB_LIB_SPEC -Wl,-rpath,/nix/store/v0qsb13w275f0fk5zphai6dsszgn848p-sqlite-3.51.2/lib  -lm      \
       >       sqlite3.o -Wl,-rpath,$TCLLIBDIR
       > gcc -fPIC -O2 -g  -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_THREADSAFE=1    -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -DNDEBUG -I. -I/build/sqlite-src-3510200/src -I/build/sqlite-src-3510200/ext/rtree -I/build/sqlite-src-3510200/ext/icu -I/build/sqlite-src-3510200/ext/fts3 -I/build/sqlite-src-3510200/ext/session -I/build/sqlite-src-3510200/ext/misc  -o sqlite3 \
       >      shell.c sqlite3.c \
       >      \
       >       -DSQLITE_DQS=0 -DSQLITE_ENABLE_FTS4 -DSQLITE_ENABLE_RTREE -DSQLITE_ENABLE_EXPLAIN_COMMENTS -DSQLITE_ENABLE_UNKNOWN_SQL_FUNCTION -DSQLITE_ENABLE_STMTVTAB -DSQLITE_ENABLE_DBPAGE_VTAB -DSQLITE_ENABLE_DBSTAT_VTAB -DSQLITE_ENABLE_BYTECODE_VTAB -DSQLITE_ENABLE_OFFSET_SQL_FUNC -DSQLITE_ENABLE_PERCENTILE -DSQLITE_STRICT_SUBTYPE=1  \
       >         -Wl,-rpath,/nix/store/v0qsb13w275f0fk5zphai6dsszgn848p-sqlite-3.51.2/lib  -lm
       > buildPhase completed in 1 minutes 5 seconds
       > Running phase: checkPhase
       > check flags: SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash VERBOSE=y test
       > /nix/store/4qn09hpbv6fxdcya38iff757b366y889-tcl-8.6.16/bin/tclsh8.6 /build/sqlite-src-3510200/tool/srctree-check.tcl
       > gcc -fPIC -O2 -g  -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_THREADSAFE=1    -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -DNDEBUG -I. -I/build/sqlite-src-3510200/src -I/build/sqlite-src-3510200/ext/rtree -I/build/sqlite-src-3510200/ext/icu -I/build/sqlite-src-3510200/ext/fts3 -I/build/sqlite-src-3510200/ext/session -I/build/sqlite-src-3510200/ext/misc  -o fuzzcheck -I/build/sqlite-src-3510200/test -I/build/sqlite-src-3510200/ext/recover -DSQLITE_OSS_FUZZ -DSQLITE_ENABLE_BYTECODE_VTAB -DSQLITE_ENABLE_CARRAY -DSQLITE_ENABLE_DBPAGE_VTAB -DSQLITE_ENABLE_DBSTAT_VTAB -DSQLITE_ENABLE_DESERIALIZE -DSQLITE_ENABLE_EXPLAIN_COMMENTS -DSQLITE_ENABLE_FTS3_PARENTHESIS -DSQLITE_ENABLE_FTS4 -DSQLITE_ENABLE_FTS5 -DSQLITE_ENABLE_GEOPOLY -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_MEMSYS5 -DSQLITE_ENABLE_NORMALIZE -DSQLITE_ENABLE_OFFSET_SQL_FUNC -DSQLITE_ENABLE_PERCENTILE -DSQLITE_ENABLE_PREUPDATE_HOOK -DSQLITE_ENABLE_RTREE -DSQLITE_ENABLE_SESSION -DSQLITE_ENABLE_STMTVTAB -DSQLITE_ENABLE_UNKNOWN_SQL_FUNCTION -DSQLITE_ENABLE_STAT4 -DSQLITE_ENABLE_STMT_SCANSTATUS -DSQLITE_JSON_MAX_DEPTH=500 -DSQLITE_MAX_MEMORY=50000000 -DSQLITE_MAX_MMAP_SIZE=0 -DSQLITE_OMIT_LOAD_EXTENSION -DSQLITE_PRINTF_PRECISION_LIMIT=1000 -DSQLITE_PRIVATE="" -DSQLITE_STRICT_SUBTYPE=1 -DSQLITE_STATIC_RANDOMJSON /build/sqlite-src-3510200/test/fuzzcheck.c /build/sqlite-src-3510200/test/ossfuzz.c /build/sqlite-src-3510200/test/fuzzinvariants.c /build/sqlite-src-3510200/ext/recover/dbdata.c /build/sqlite-src-3510200/ext/recover/sqlite3recover.c /build/sqlite-src-3510200/test/vt02.c /build/sqlite-src-3510200/ext/misc/randomjson.c sqlite3.c -Wl,-rpath,/nix/store/v0qsb13w275f0fk5zphai6dsszgn848p-sqlite-3.51.2/lib  -lm
       > gcc -fPIC -O2 -g  -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_THREADSAFE=1    -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -DNDEBUG -I. -I/build/sqlite-src-3510200/src -I/build/sqlite-src-3510200/ext/rtree -I/build/sqlite-src-3510200/ext/icu -I/build/sqlite-src-3510200/ext/fts3 -I/build/sqlite-src-3510200/ext/session -I/build/sqlite-src-3510200/ext/misc  -o sessionfuzz /build/sqlite-src-3510200/test/sessionfuzz.c -Wl,-rpath,/nix/store/v0qsb13w275f0fk5zphai6dsszgn848p-sqlite-3.51.2/lib  -lm
       > /build/sqlite-src-3510200/test/sessionfuzz.c:695:10: fatal error: zlib.h: No such file or directory
       >   695 | #include <zlib.h>
       >       |          ^~~~~~~~
       > compilation terminated.
       > make: *** [/build/sqlite-src-3510200/main.mk:2305: sessionfuzz] Error 1
       For full logs, run:
         nix log /nix/store/k8l3knqapg2np2sv1rf7lickwj4hp6wp-sqlite-3.51.2.drv
error: Cannot build '/nix/store/s46mnj8i5dh5gg9wsj8pblxs36ndkrip-bitcoin-30.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3drr517ryx1sdyyq8svwd9zjvx36a7q6-bitcoin-30.2
error: Cannot build '/nix/store/sjsl0w3zjixy9h8crnmfgwbr8rvqcrhv-bitcoind-30.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rpm5kfci0ga6c8hz5b1955apfg98w9i1-bitcoind-30.2
error: Cannot build '/nix/store/hbs1r55k9wcwn5yaaiy7lwblrm3hrrmr-bindir.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rj2afv9g7jjh18idm7f6hqddvkw7qckm-bindir
error: Cannot build '/nix/store/0hx5pbhy9xql9lgy2xsh507ybl35xvgk-basicswap-0.14.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h5xf4ym691fvv448f45dqy4nzbjlzbm3-basicswap-0.14.4
         /nix/store/iqdxrisyhf49ff38x5ryjl24a9in88b3-basicswap-0.14.4-dist
error: Cannot build '/nix/store/nvz6c0yyymj69gdq4cnxm72b9d1y3qfr-blockstream-electrs-0.4.1-unstable-2024-11-25.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/snmb1lbqx4sskqy0xjc6vfcp1icsr2ca-blockstream-electrs-0.4.1-unstable-2024-11-25
error: Cannot build '/nix/store/vffi41l6cw056z48ah8jpzpyhinhn4if-review-shell.drv'.
       Reason: 4 dependencies failed.
       Output paths:
         /nix/store/ddk5vi24raprw04lkpypsbn59kym1dsg-review-shell


--------- Report for 'x86_64-linux' ---------
5 packages failed to build:
basicswap basicswap.dist bitcoin bitcoind blockstream-electrs

1 package built:
nixpkgs-manual

```
