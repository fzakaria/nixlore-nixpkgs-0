From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] check-meta: test the package before reading config
Date: Sun, 09 Aug 2026 21:07:08 +0000
Message-ID: <550905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550905
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking a derivation's validity read `config.allowUnfree` and `config.allowBroken` before looking at the package at all, so both were forced even for packages that are neither unfree nor broken.

That is a latent cycle. Nixpkgs accepts `config` as a function, and such a function is passed `pkgs`, so demanding a `config` option while `pkgs` is still being evaluated closes a loop. On Darwin the loop really does close, because the final stdenv stage asserts

    assert prevStage.libiconv == prevStage.darwin.libiconv;

and comparing two derivations forces `outPath`, which `lib.extendDerivation` guards behind the derivation's validity, which reads `config`. So

    (import <nixpkgs> {
      system = "aarch64-darwin";
      config = { lib, pkgs }: { allowUnfree = lib.isAttrs pkgs; };
    }).config.allowUnfree

fails with an infinite recursion, while the same expression evaluates on x86_64-linux, whose stdenv never forces a derivation while the package set is still being assembled.

Test `meta.license` and `meta.broken` before reaching for `config`. Both decisions stay hoisted out of the per-package lambdas, so nothing is specialised per call and no lookup moves into the hot path; the resulting derivations are unchanged.

`tests.config-nix-unit.testStandaloneConfigFunctionPkgs` covers the expression above. It has been failing on aarch64-darwin in every nixpkgs-review, since that derivation takes the whole tree as a build input and is rebuilt for every pull request.

Assisted-by: claude-code with claude-opus-5[1m]-high

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/550905
base-commit: 9a43a6e062c58a8260da4380a64bf6da58a43595
