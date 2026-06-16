From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Tue, 16 Jun 2026 14:09:30 +0000
Message-ID: <531744.c4719667274@nixpkgs.nixlore.dev>
In-Reply-To: <531744@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#issuecomment-4719667274
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got out of my wheelhouse of understanding—& no patterns in Nixpkgs to draw from. I let an LLM run on the code while I went for a walk then massaged/cleaned up the code (some wacky Nix patterns). I’m not really happy about it & it needs to be reported upstream, but it’s either have a bug-fixing substitution (in a separate commit) to get a ‘supported platform’ supported **or** that specific commit is dropped + `aarch64-linux` needs to be marked as ‘broken’.

I verified the code to compile on x86, aarch64 (phone), & pkgsCross.

```console
$ uname -m
aarch64
$ nix-build -A mirth --builders ""
Stack size hard limit is 2097152, which is less than the desired 62914560. If possible, increase the hard limit, e.g. with 'ulimit -Hs 61440'.
/nix/store/bl1an3kxnfgj6jrcjckhqvg26khlz0zp-mirth
$ cat result/bin/mirth 
#! /nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash -e
exec "/nix/store/xq78rpivniz65yw4798flasjk6wyvgz7-mirth-bin/bin/mirth"  -P /nix/store/lwq12jl7k3xar25x9im3hpf9a9pa6gm9-mirth-lib/lib/mirth "$@" 
$ file /nix/store/xq78rpivniz65yw4798flasjk6wyvgz7-mirth-bin/bin/mirth
/nix/store/xq78rpivniz65yw4798flasjk6wyvgz7-mirth-bin/bin/mirth: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, not stripped
$ result/bin/mirth --help
Usage:   /nix/store/xq78rpivniz65yw4798flasjk6wyvgz7-mirth-bin/bin/mirth [options] input-file

  -o, --output-file OUTPUT_FILE             Test argument
  -c, --compile-only                        Compile code without running codegen step
  -e, --entry-point ENTRY_POINT             Custom entry point word for compilation
  -p, --package (PACKAGE:PATH)*             Package locations
  -P, --package-search-path SEARCH_PATH*    Package search paths
  --docs PATH                               Directory in which to output documentation.
  --debug                                   Emit debugging information during codegen
```

@GaetanLepage @mrcjkb @PerchunPak yay or nay?
