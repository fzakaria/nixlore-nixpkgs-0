From: "ultrasaw" <ultrasaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: make static archive fixup deterministic
Date: Fri, 22 May 2026 10:01:54 +0000
Message-ID: <522975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522975
X-GitHub-Login: ultrasaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A follow up on https://github.com/NixOS/nixpkgs/pull/522752 as advised by @RossSmyth

This change is intended to fix Darwin static archive reproducibility after the generic strip fixup hook runs. I used `unity-test` as a focused reproducer because it builds a static archive and previously failed `--rebuild` due to only the Darwin archive symbol table metadata differing.

Fix: use `ar -s` instead of `ranlib` when restoring static archive indexes after stripping on Darwin.
On Darwin, cctools `ranlib` can rewrite archive symbol tables with sandbox uid/gid metadata, causing non-deterministic outputs. `ar -s` restores the archive index while keeping deterministic archive metadata.

Targets `staging` because it changes generic stripping/bintools setup behavior and causes a broad Darwin rebuild.

Assisted-by: OpenCode (openai/gpt-5.5)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Testing
On the fixed branch:
- [x] `nix build .#unity-test -L --keep-failed`
- [x] `nix build .#unity-test -L --rebuild --keep-failed`
- [x] `ar -tv ./result/lib/libunity.a`

The final archive now contains deterministic metadata:
```text
---------       0/0          1192 Jan  1 01:00 1970 __.SYMDEF
rw-r--r--       0/0         24696 Jan  1 01:00 1970 src_unity.c.o
```
I attempted targeted `nixpkgs-review` against `staging`, but it failed before giving useful coverage due to dependency failures in the `staging` review environment. That's why I didn't check the `nixpkgs-review` box.
Given that this touches `bintools-wrapper` strip fixup, broader validation seem appropriate for staging/Hydra or reviewer-requested targeted builds (suggestions welcome!).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/522975
base-commit: c8983be99d0bc270cf065bb88149c9cc142f1740
