From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] adl: various
Date: Tue, 21 Jul 2026 19:51:17 +0000
Message-ID: <544322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544322
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look inside this package because of #287962, and noticed a few other things while I was here.

Changes:

switch ueberzug->ueberzugpp
>Done as part of #287962

add `runHooks` {pre,post}Install
>Just for good measure

move old `buildInputs` to `makeWrapper` call
>Self-explanatory

add `pkgs.coreutils`, `pkgs.getopt`, and `pkgs.gnused` to `makeWrapper` PATH prefix
> `pkgs.coreutils` because the bash script calls `mktemp --dry-run`, which is a GNU-specific option, so if your `$PATH` contains a different version, it will fail.  The other two are called by the main script (and are easy to miss because they're on just about everyone's `$PATH` already).

add `pkgs.bashNonInteractive` as buildInput (for `patchShebangs`)
>The main script calls `/usr/bin/env bash`, but `patchShebangs` will catch this as long as `pkgs.bash` (in this case `pkgs.bashNonInteractive`) is a `buildInput`.

enable `installCheck`
>To make sure the resulting script at least runs.

add `versionCheckHook` as a `nativeInstallChecklInputs`
>To make `installCheck` do something.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/544322
base-commit: def04238a2daa108a94c36c5cccc6f24850e6fbb
