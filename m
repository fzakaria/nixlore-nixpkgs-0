From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.acpi_call: install module through modules_install
Date: Sat, 17 Oct 2026 20:42:07 +0000
Message-ID: <575394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575394
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the `acpi_call` module in a NixOS configuration fails with the following error:
```
structuredAttrs is enabled
created 17 symlinks in user environment
structuredAttrs is enabled
kernel version is 6.18.57
cat: misc/acpi_call.ko.cer: No such file or directory
```
The custom `installPhase` copied `acpi_call.ko` manually, bypassing `scripts/Makefile.modinst`. The module was therefore not stripped, not compressed, and — since the kernel now signs modules deterministically with `kmodigest` (PR #571181) — not signed and missing the per-module certificate that the kmod aggregator expects next to every external module, breaking the module closure of hosts using `acpi_call`.

Use the upstream install target, which runs the kernel's modules_install, so modinst strips, signs and compresses the module and emits `acpi_call.ko.cer` alongside it.

Assisted-by: Kilo Code (GLM-5.3-Flash)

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Tested with
```
nix build --impure --expr '
  ((import ./. {}).nixos ({ config, ... }: {
    boot.extraModulePackages = [ config.boot.kernelPackages.acpi_call ];
  })).config.system.modulesTree
'
```
The folder structure of `linuxPackages.acpi_call` looks like this now:
```
/nix/store/9pcza19za35gh1rrspg79q8z3ib32057-acpi-call-1.2.2-6.18.57
├── bin
│   └── test_discrete_video_off.sh
└── lib
    └── modules
        └── 6.18.57
            └── misc
                ├── acpi_call.ko.cer
                └── acpi_call.ko.xz
```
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575394
base-commit: 5470e5399c8f5ece09ccc3804a655646e2b9d578
