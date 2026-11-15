From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoModule: fix GO_LDSO environment variable
Date: Sun, 15 Nov 2026 05:41:50 +0000
Message-ID: <588476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588476
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_CC_FOR_TARGET` only applies when a compiler for targetPlatform is included, which is rarely relevant here. Instead, test for `NIX_CC`. This enables properly cross-compiling dynamically-loaded CGO-disabled binaries (most commonly in the case of PIE).

Unfortunately, this is essentially unobservable right now, because our buggy usage of `GO_EXTLINK_ENABLED` means that CGO-disabled is forced to used the external linker anyway (which knows the correct interpreter). The best way to test is pretty contrived: Starting at the tip of #583737, add `-buildmode=pie` to `GOFLAGS` and try cross-compiling `hello-go`. If you `file` the output, you can see that the internal linker has selected a generic `/lib` interpreter path. With this patch applied, it selects the correct Nix one.

I don't think this environment variable (which we patch in support for) is actually necessary. Go supports a `-I` ldflag, which allows us to tell it which interpreter to use. I hope to drop that patch in the future, but for now, I want to make a minimally-correct change to establish further confidence in #583737.

I've tried several cross and native compilation cases, both for CGO-enabled and disabled packages, and I couldn't find one that resulted in `nix store make-content-addressed` having a different output path.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588476
base-commit: 709f1626d5fea6f178689c1b7a7f1b7fb1ddfa87
