From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Fri, 19 Dec 2025 22:37:56 +0000
Message-ID: <462247.c3676905527@nixpkgs.nixlore.dev>
In-Reply-To: <462247@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#issuecomment-3676905527
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>```
> $ $(nix-build -A qemu-user)/bin/qemu-ppc64 /nix/store/8ymx3z3g75sgfsfn5pfqvl43g6k1fbj2-hello-powerpc64-unknown-linux-gnuabielfv2-1.0.0.2/bin/hello
> qemu: uncaught target signal 11 (Segmentation fault) - core dumped
> [1]    2457937 segmentation fault (core dumped)  ./result-qemu-user/bin/qemu-ppc64 result/bin/hello
> ```

Can confirm the crash on hardware. Unfortunately, we seem to have more [fundamental issues](https://github.com/NixOS/nixpkgs/pull/295906) with glibc-elfv2 when it comes to native building, so my focus is mainly on glibc-elfv1 (default glibc ABI on this platform, our default for `pkgs`) & musl-elfv2 (only ABI musl supports, `pkgsStatic`).

---

ppc64-elfv1 & ppc64-musl `hello`s work.

```
puna@Yubel ~> /nix/store/n56nxj73hw6s45cix6mjfs207iqqcjyq-hello-powerpc64-unknown-linux-gnuabielfv1-1.0.0.2/bin/hello 
Hello, World!
puna@Yubel ~> /nix/store/wfi73nz25xvcrhia9vzdcxrh4jgn6676-hello-powerpc64-unknown-linux-musl-1.0.0.2/bin/hello 
Hello, World!
```

`ghc94`s build, but don't run.

```
puna@Yubel ~> /nix/store/dhv857lm0ahyfbg7np9jprg5j0b9nkz1-ghc-powerpc64-unknown-linux-gnuabielfv1-9.4.8/bin/ghci
fish: Job 1, '/nix/store/dhv857lm0ahyfbg7np9j…' terminated by signal SIGSEGV (Address boundary error)
puna@Yubel ~ [SIGSEGV]> /nix/store/p5s6ai4z34m72qr30174vwbdcq6qhc26-ghc-powerpc64-unknown-linux-gnuabielfv2-9.4.8/bin/ghci
fish: Job 1, '/nix/store/p5s6ai4z34m72qr30174…' terminated by signal SIGSEGV (Address boundary error)
puna@Yubel ~ [SIGSEGV]> /nix/store/lfqpkyr81rld6sb25z8h8lzhisssh88m-ghc-musl-powerpc64-unknown-linux-musl-9.4.8/bin/ghci
fish: Job 1, '/nix/store/lfqpkyr81rld6sb25z8h…' terminated by signal SIGSEGV (Address boundary error)
```

Identical to current behaviour of `ppc64-elfv1` on master. I'm not gonna try it, but flipping `enableUnregisterised` to `true` might fix them. Noted in https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3560760300, I think the suitability of cross-compiled `ghc94` is still getting looked into though?
