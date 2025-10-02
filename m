From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghdl-gcc
Date: Thu, 02 Oct 2025 19:40:11 +0000
Message-ID: <447662.c3362682583@nixpkgs.nixlore.dev>
In-Reply-To: <447662@nixpkgs.nixlore.dev>
References: <447662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447662#issuecomment-3362682583
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the ideal solution, but solve the "missing file" error.
However it still isn't building and I can't manage to find the next error in the log by grepping.
There's probably more to it than hard-coded paths.

```diff
  buildPhase = lib.optionalString (backend == "gcc") ''
    make copy-sources
    mkdir gcc-objs
    cd gcc-objs
+   substituteInPlace ../gcc-${gcc-unwrapped.version}/{libcc1,gcc,zlib,libbacktrace}/configure  \
+     --replace-fail '/usr/bin/file' '${lib.getExe file}'
    ../gcc-${gcc-unwrapped.version}/configure \
      --with-native-system-header-dir=/include \
      --with-build-sysroot=${lib.getDev glibc} \
      --prefix=$out \
      --enable-languages=c,vhdl \
```
