From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chatgpt: prefer host desktop integration tools
Date: Tue, 13 Oct 2026 16:11:39 +0000
Message-ID: <573641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573641
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

ChatGPT currently puts its lsb_release and xdg-utils ahead of the caller's tools. Keep them as fallbacks so caller desktop opener wrappers and distribution-reporting tools take precedence.
```diff
- prefix PATH: lsb-release, xdg-utils
+ suffix PATH: lsb-release, xdg-utils
```
## Evidence

Disposable probes imported the actual Nix recipe with fixture dependency paths and executed its generated wrapper using Nixpkgs makeWrapper on x86_64-linux. Before this change, packaged xdg-open, xdg-settings, and lsb_release won over competing caller commands. Afterward, caller commands won; the packaged commands remained available with an empty caller PATH.

`nixpkgs-review pr 573641 --eval github --checkout merge --systems "x86_64-linux aarch64-linux aarch64-darwin" --tests --additional-package chatgpt --no-shell` passed for reviewed head `d76e4a10a8f0`. The review used an immutable PR snapshot and built the full default-backend ChatGPT package on all three systems.

A headless check of installed xdg-utils 1.2.1 also verified its browser override without launching a browser. Graphical file/URI opening and portal integration were not exercised.

## Merge Danger

**Door:** two-way. Revert the commit to restore the prior wrapper behavior.

**Blast Radius:** package. Selecting a different caller executable changes the application runtime; the packaged dependency remains available as a fallback.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573641
base-commit: df4c47d1f90349efe2c30b8391ffd652cfb788ee
