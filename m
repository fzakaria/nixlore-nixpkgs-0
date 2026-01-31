From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: fix patches
Date: Sat, 31 Jan 2026 14:05:59 +0000
Message-ID: <485631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485631
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the systemd patches is no longer applying on the master branch of nixpkgs:

- [0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch](https://github.com/NixOS/nixpkgs/blob/54b154f971b71d260378b284789df6b272b49634/pkgs/os-specific/linux/systemd/0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch)

This is because on upstream `sd_bus *bus;` is `sd_bus *bus = NULL;` for version `v258.3`, which is the current version of the nixpkgs master branch.

Note that this PR also caused other patches to change, because hashes and file positions changed.
I can change my branch to only include the `0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch` if needed.

## Things done

I have done the following:

- `git checkout v258.3`
- `git am 00*.patch`
- One patch failed to apply
- `git am --show-current-patch=diff`
- Applied the patch manually
- `git add .`
- `git am --continue`
- `git -c format.signoff=false format-patch v258.3 --no-numbered --zero-commit --no-signature`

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## Context / Out Of Scope

I encountered this issue, because I am developing a feature to be able to change the systemd boot loader colors in its config instead of changing them during compile time.
This is why I am trying to rebase the patches on the systemd `main` branch, but they did not apply to the current systemd version.
Also I am trying to get a develop shell for systemd, and when I run `nix develop nixpkgs#systemd` I get the following error:
```
error: output '/nix/store/3i511sknkfq83zzcw1h3sjs9vr1pn4fm-systemd-258.2-env-dev' is not allowed to refer to the following paths:
         /nix/store/f43k3lffqlz3n864inxz8zf28jvks1q6-bash-interactive-5.3p3
         /nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3
```
Is there an easy way to fix that?

After rebasing the patches on the systemd `main` branch; is there a way for me to submit those patches as a PR for nixpkgs or are patches from non-release version not useful?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485631
base-commit: 54b154f971b71d260378b284789df6b272b49634
