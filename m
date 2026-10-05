From: "chenxin-yan" <chenxin-yan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clipboard-jh: fix darwin build
Date: Mon, 05 Oct 2026 18:26:10 +0000
Message-ID: <570577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570577
X-GitHub-Login: chenxin-yan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#569550 pinned `clipboard-jh` to `gcc15Stdenv` on every platform to work around GCC 16. On Darwin that swaps clang for g++, which rejects the `-fobjc-arc` flag upstream's CMake adds on Apple, so every object fails:

```
g++: error: unrecognized command-line option '-fobjc-arc'; did you mean '-fobjc-gc'?
```

This keeps `gcc15Stdenv` on Linux and goes back to the default (clang) stdenv on Darwin.

Verification:
- The x86_64-linux and aarch64-linux `drvPath`s are identical before and after, so there are no Linux rebuilds.
- Built on aarch64-darwin. `echo hi | cb copy && cb paste` round-trips.

## Things done

- Built on platform:
  - [ ] x86_64-linux (drvPath unchanged)
  - [ ] aarch64-linux (drvPath unchanged)
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

AI disclosure: the pi coding agent (Anthropic claude-opus-5-5) helped diagnose the failure and draft the change, the commit message, and this description. I reviewed and tested them before submitting.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570577
base-commit: b64991322e3a7758a91d6fe42db677dfe22707ae
