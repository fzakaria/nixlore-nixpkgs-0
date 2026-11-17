From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages.compiler-rt: only patch Python scripts for native compilation to prevent infinite recursion
Date: Tue, 17 Nov 2026 17:54:08 +0000
Message-ID: <589599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589599
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before https://github.com/NixOS/nixpkgs/pull/564731 the Python shebangs in `compiler-rt` were not patched at all, but for completeness this was added when fixing Bash shebangs. For `hostPlatform.useLLVM` this caused infinite recursion (so it was excluded from the start) and it [broke eval for various platforms/configurations](https://github.com/NixOS/nixpkgs/pull/580968).

Today I ran into another infinite recursion issue ([admittedly for a weird configuration](https://github.com/SFrijters/nix-qemu-esp32c3-rust-example/actions/runs/44105654435/job/134117168016)), and it made me think that it might be a good idea to restrict the use of Python even further, since it might break other obscure configurations as well for relatively little gain.

So I propose to restrict this to native compilation only and to ideally put this last-minute change into the 26.11 release. We won't lose functionality compared to 26.05 and people won't start to rely on it in 26.11.

Only checked for eval, not build.

* `nix-build --impure --expr 'let pkgsX86 = import ./. { system = "x86_64-linux"; }; in pkgsX86.hello'`
* `nix-build --impure --expr 'let pkgsDarwin = import ./. { system = "aarch64-darwin"; }; in pkgsDarwin.hello'`
* `nix-build --impure --expr 'let pkgsX86 = import ./. { system = "x86_64-linux"; }; in pkgsX86.pkgsLLVM.hello'`
* `nix-build --impure --expr 'let pkgsCross = import ./. { system = "aarch64-darwin"; crossSystem = { system = "aarch64-darwin"; rust.rustcTargetSpec = "riscv32imc-unknown-none-elf"; }; }; in pkgsCross.hello'` <-- fixed

@peterwaller-arm Thoughts?

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589599
base-commit: 2d7cd73dbfb1751f9ead31888a23552c8dae76ae
