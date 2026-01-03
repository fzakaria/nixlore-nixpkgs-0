From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hydra
Date: Sat, 03 Jan 2026 12:20:55 +0000
Message-ID: <476278.c3707019066@nixpkgs.nixlore.dev>
In-Reply-To: <476278@nixpkgs.nixlore.dev>
References: <476278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476278#issuecomment-3707019066
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it is worth bisecting, it broke from gcc15.
I can't remember all the details at this point, but I had this failure by picking #440456 on top of `master` before it got merged.
You can probably check by building this just before last `staging-next` merge:
```bash
nix-build --expr 'with import ./. {}; (hydra.override { stdenv = gcc15Stdenv; libpqxx = libpqxx.override { stdenv = gcc15Stdenv; }; })'

# with asan:
nix-build --expr 'with import ./. {}; (hydra.override { stdenv = gcc15Stdenv; libpqxx = libpqxx.override { stdenv = gcc15Stdenv; }; }).overrideAttrs (old: { env = old.env // { NIX_CFLAGS_COMPILE = "-fsanitize=address"; ASAN_OPTIONS = "detect_leaks=0"; }; })'
```
If you remove either of `stdenv = gcc15Stdenv` overrides tests pass and `hydra` builds.
