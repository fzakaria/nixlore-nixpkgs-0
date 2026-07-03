From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcre2: modernize a bit
Date: Fri, 03 Jul 2026 11:20:58 +0000
Message-ID: <531821.r4625381134@nixpkgs.nixlore.dev>
In-Reply-To: <531821@nixpkgs.nixlore.dev>
References: <531821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531821#pullrequestreview-4625381134
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM, Thanks! Built on `x86_64-linux`, `aarch64-linux` (`x86_64-darwin` is in progress). Just make sure to resolve the merge conflict please.

Files Differ
> nix store make-content-addressed gives the same path before and after these changes. But ca-derivations are not a thing yet, so yay, let's rebuild the world.

That is not the case for me. The built binaries change due to a difference `pcre2` storepath but other than that they are the same
```
307,309c307,309
< 00001320: 322e 3300 2f6e 6978 2f73 746f 7265 2f72  2.3./nix/store/r
< 00001330: 6368 3072 3869 7630 3866 736a 6479 3735  ch0r8iv08fsjdy75
< 00001340: 7639 6839 6468 6270 376a 7263 6939 692d  v9h9dhbp7jrci9i-
---
> 00001320: 322e 3300 2f6e 6978 2f73 746f 7265 2f78  2.3./nix/store/x
> 00001330: 327a 6a63 3437 706b 6863 7778 7234 6979  2zjc47pkhcwxr4iy
> 00001340: 7635 786a 3368 6471 667a 666e 7964 392d  v5xj3hdqfzfnyd9-
```
Benchmark
## Before
```
Benchmark 1: nix build .#pcre2 --rebuild
  Time (mean ± σ):     43.060 s ±  0.370 s    [User: 0.399 s, System: 0.410 s]
  Range (min … max):   42.691 s … 43.915 s    10 runs
```
## After
```
Benchmark 1: nix build .#pcre2 --rebuild
  Time (mean ± σ):     13.485 s ±  1.013 s    [User: 0.398 s, System: 0.429 s]
  Range (min … max):   11.127 s … 14.683 s    10 runs
```
---

> Also, I don't think @ttuegel is active anymore, so if some of you are interested in being in `pcre2.meta.maintainers`...

I'm personally don't have much experience with `pcre2` right now but I can try to take a look at PRs touching it.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
