From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] doc/javascript: note buildNpmPackage's patch phase runs in npmDeps
Date: Mon, 30 Nov 2026 01:55:50 +0000
Message-ID: <595325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595325
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildNpmPackage` forwards `prePatch`, `patches` and `postPatch` to `fetchNpmDeps`, but not `nativeBuildInputs`. So a `postPatch` that calls a tool from `nativeBuildInputs` fails while fetching the dependencies, e.g. with `jq` in `nativeBuildInputs`:
```
Running phase: patchPhase
/nix/store/...-stdenv-linux-no-cc/setup: line 263: jq: command not found
```
Several packages already work around this with `${lib.getExe jq}`. This documents the previously undocumented forwarding and the workaround.

The pnpm and Yarn Berry sections have similar notes on patching:

https://github.com/NixOS/nixpkgs/blob/df47ffe0cc4fadb42f9c34ecee8aff053ee10b6f/doc/languages-frameworks/javascript.section.md?plain=1#L342

https://github.com/NixOS/nixpkgs/blob/df47ffe0cc4fadb42f9c34ecee8aff053ee10b6f/doc/languages-frameworks/javascript.section.md?plain=1#L670-L672

---

The second commit closes an unterminated quote in the `jq` example for overriding `package.json` in the same file.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/595325
base-commit: ddd3346869d88e86d2a7ff9893f1fc0b530ef7dd
