From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell.compiler.ghc94: Backport PPC64 ELFv2 support
Date: Mon, 29 Dec 2025 12:56:29 +0000
Message-ID: <475036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475036
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted from #462247

> `ghc94`s build, but don't run.
>
> ```
> puna@Yubel ~> /nix/store/dhv857lm0ahyfbg7np9jprg5j0b9nkz1-ghc-powerpc64-unknown-linux-gnuabielfv1-9.4.8/bin/ghci
> fish: Job 1, '/nix/store/dhv857lm0ahyfbg7np9j…' terminated by signal SIGSEGV (Address boundary error)
> puna@Yubel ~ [SIGSEGV]> /nix/store/p5s6ai4z34m72qr30174vwbdcq6qhc26-ghc-powerpc64-unknown-linux-gnuabielfv2-9.4.8/bin/ghci
> fish: Job 1, '/nix/store/p5s6ai4z34m72qr30174…' terminated by signal SIGSEGV (Address boundary error)
> puna@Yubel ~ [SIGSEGV]> /nix/store/lfqpkyr81rld6sb25z8h8lzhisssh88m-ghc-musl-powerpc64-unknown-linux-musl-9.4.8/bin/ghci
> fish: Job 1, '/nix/store/lfqpkyr81rld6sb25z8h…' terminated by signal SIGSEGV (Address boundary error)
> ```
>
> Identical to current behaviour of `ppc64-elfv1` on master. I'm not gonna try it, but flipping `enableUnregisterised` to `true` might fix them. Noted in https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3560760300, I think the suitability of cross-compiled `ghc94` is still getting looked into though?

> I'm unsure about the patch for GHC 9.4, if we can't verify that it works. Should we postpone that until these run in the first place?

> Seems like ppc64le has similar issues with cross-compiled registerised GHC segfaulting. Maybe a general issue on (64-bit) POWER? https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3695118416
>
> I'm fine with pulling the GHC 9.4 changes out for now until they're actually needed (bootstrapping off of cross-compiled GHC).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475036
base-commit: ced569a0a24151f1259a82b30845839d342db58b
