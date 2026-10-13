From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chatgpt: isolate launcher utilities from application PATH
Date: Tue, 13 Oct 2026 16:11:50 +0000
Message-ID: <573644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573644
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

ChatGPT prepends Coreutils in both its package wrapper and its shell launcher. Moving only the outer PATH entry leaves the launcher overriding caller tools. Bind cache and locking commands to absolute managed paths, remove the launcher's runtimeInputs, and retain Coreutils as an application PATH fallback.
```text
launcher cache operations -> absolute Coreutils/flock paths
application PATH -> caller tools, then Coreutils fallback
```
## Evidence

The generated launcher passed ShellCheck and cache initialization/reuse probes with an empty PATH and with deliberately failing caller utilities. It preserved PATH, argument boundaries, and Wayland flags. A complete package-wrapper-plus-launcher probe confirmed caller mkdir priority.

A disposable combination with the existing cache-repair implementation passed its nine recovery, argument, Wayland, and locking tests after binding the additional helper calls to absolute paths. That combination is a compatibility probe, not part of this branch. When the two changes are combined, new find/flock/rm call sites must also stay managed.

`nixpkgs-review pr 573644 --eval github --checkout merge --systems "x86_64-linux aarch64-linux aarch64-darwin" --tests --additional-package chatgpt --no-shell` passed for reviewed head `35a5d34b9aa0`, using an immutable PR snapshot. The full default-backend ChatGPT package built on all three systems, including the changed Linux launcher. An authenticated ChatGPT session was not exercised.

## Merge Danger

**Door:** two-way. Revert the commit to restore the prior wrapper behavior.

**Blast Radius:** package. Cache preparation keeps managed utility paths. Future launcher helper additions need absolute paths as well.

AI assistance: Codex (GPT-6) helped prepare the code, disposable validation harnesses, and this description. Validation used Python, Nix expression evaluation, Bash, Nixpkgs makeWrapper, and ShellCheck where noted. No additional test files are included in these wrapper changes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573644
base-commit: df4c47d1f90349efe2c30b8391ffd652cfb788ee
