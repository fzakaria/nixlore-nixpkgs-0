From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] openbsd: fix package and static builds
Date: Fri, 14 Aug 2026 03:42:42 +0000
Message-ID: <552510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552510
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Fix OpenBSD cross-compilation support and update the patches used by NixBSD.

- Refresh the kernel init path and boot phase patches (NixBSD).
- Fix OpenBSD kernel and bootloader cross builds with current Clang, lld, and objcopy.
- Fix `makefs` compatibility headers shadowing OpenBSD target headers.
- Build OpenBSD static binaries as static PIE, as required by `rcrt0`.

This addresses OpenBSD cross-build and static-linking issues noted after the [OpenBSD 7.9 source update in NixOS/nixpkgs#534600](https://github.com/NixOS/nixpkgs/pull/534600).

I also opened a PR upstream for the `-pie` flag, so it get's handled by default in the future https://github.com/llvm/llvm-project/pull/216907

## What was built

All 97 supported cross-compiled OpenBSD derivations, both normally and with `pkgsStatic`:
```nix
nix build --impure --no-link --keep-going --expr '
  let
    p = import ./. {
      system = builtins.currentSystem;
      crossSystem = "x86_64-unknown-openbsd";
    };
    packagesFor = ps:
      let
        scope = removeAttrs ps.openbsd [
          "boot-config"
          "boot-ctags"
          "compatHook"
        ];
      in
      builtins.filter
        (d: p.lib.isDerivation d && p.lib.meta.availableOn ps.stdenv.hostPlatform d)
        (builtins.attrValues scope);
  in
  packagesFor p ++ packagesFor p.pkgsStatic
'
```
A representative static binary was also inspected:
```
ELF 64-bit LSB pie executable, x86-64, OpenBSD, static-pie linked
```
_Assisted-by: Codex (GPT-5.6-Sol)_

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/552510
base-commit: 77ae70a6880918e5358e862be93a04eb7a07f450
