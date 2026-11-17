From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] pkgs/build-support: performance improvements for key fetchers
Date: Tue, 17 Nov 2026 00:17:48 +0000
Message-ID: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting in `fetchgithub`, going down the chain.

Most commits are fairly basic churn of inlining variables, done with LSP code actions. Commits with real logic change that need careful review are:
- c9fbb4ded617
- b303421d8535
- aa8d8f03e31b
- 3b3d8947ac4c

Stats diff for my devshell (hash remains the same):
```json
{
  "attrset": {
    "lookups": "-2.72%",
    "merges": "-0.39%",
    "mergeCopies": "-0.03%"
  },
  "list": {
    "concats": "-1.12%"
  },
  "parser": {
    "expressions": "+0.01%"
  },
  "memoryBytes": {
    "envs": "-2.66%",
    "list": "-10.35%",
    "sets": "-0.3%",
    "symbols": "+0.01%",
    "values": "-1.98%",
    "total": "-1.19%"
  },
  "speed": {
    "primops": "-2.69%",
    "functionCalls": "-4.07%",
    "thunksMade": "-1.54%",
    "thunksAvoided": "-2.32%"
  }
}
```
:)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589252
base-commit: 2c393d268a8a8ec29809cd12a0b3e1c4d84d4777
