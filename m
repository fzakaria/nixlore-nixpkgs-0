From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] meson: 1.10.2 -> 1.12.0, modernize
Date: Sun, 13 Sep 2026 09:05:44 +0000
Message-ID: <548621.c5652359136@nixpkgs.nixlore.dev>
In-Reply-To: <548621@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621#issuecomment-5652359136
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dtc` fails to build in `staging` after `meson` update as:

```
dtc> [256/334] Linking target tests/dumptrees
dtc> FAILED: [code=1] tests/dumptrees
dtc> gcc  -o tests/dumptrees tests/dumptrees.p/dumptrees.c.o -Wl,--fatal-warnings -Wl,--as-needed -Wl,--no-undefined '-Wl,-rpath,$ORIGIN/../libfdt' -Wl,--start-group tests/libtrees.a libfdt/libfdt.so.1.7.2 -Wl,--end-group
dtc> /nix/store/sli559xrj07ad5z4z42r4yzh7v592vff-binutils-2.46.1/bin/ld.bfd: warning: tests/libtrees.a.p/trees.S.o: missing .note.GNU-stack section implies executable stack
dtc> /nix/store/sli559xrj07ad5z4z42r4yzh7v592vff-binutils-2.46.1/bin/ld.bfd: NOTE: This behaviour is deprecated and will be removed in a future version of the linker
dtc> collect2: error: ld returned 1 exit status
```

Probably due to warning/error switch. Upstream removed `.S` file without stack markings in https://github.com/dgibson/dtc/commit/214372a27398121f8266cf9bb9592561508c4c0f
