From: "dvdkon" <dvdkon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `hardeningDisable` environment variable does nothing
Date: Sat, 31 Aug 2024 09:49:38 +0000
Message-ID: <101979.c2322846044@nixpkgs.nixlore.dev>
In-Reply-To: <101979@nixpkgs.nixlore.dev>
References: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979#issuecomment-2322846044
X-GitHub-Login: dvdkon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to disable gcc hardening in a nix shell by setting an empty `NIX_HARDENING_ENABLE` environment variable.

```
$ env NIX_HARDENING_ENABLE= NIX_DEBUG=1 gcc
HARDENING: disabled flags: pie pic fortify3 format zerocallusedregs stackprotector fortify strictoverflow trivialautovarinit
extra flags before to /nix/store/llmjvk4i2yncv8xqdvs4382wr3kgdmvp-gcc-13.2.0/bin/gcc:
  ''
original flags to /nix/store/llmjvk4i2yncv8xqdvs4382wr3kgdmvp-gcc-13.2.0/bin/gcc:
  ''
extra flags after to /nix/store/llmjvk4i2yncv8xqdvs4382wr3kgdmvp-gcc-13.2.0/bin/gcc:
  -B/nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52/lib/
  -idirafter
  /nix/store/0c5jp9d9h9818arr6s21xibgjl1ybql0-glibc-2.39-52-dev/include
  -idirafter
  /nix/store/llmjvk4i2yncv8xqdvs4382wr3kgdmvp-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/include-fixed
  -B/nix/store/p44qan69linp3ii0xrviypsw2j4qdcp2-gcc-13.2.0-lib/lib
  -B/nix/store/r73z9i18vbjcph7k2f3isrysxzx6sqjx-gcc-wrapper-13.2.0/bin/
  -frandom-seed=i2wn0hajba
```
