From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] renode-dts2repl: 0-unstable-2026-11-20 -> 0-unstable-2026-12-01
Date: Tue, 01 Dec 2026 17:13:45 +0000
Message-ID: <596188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596188
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update renode-dts2repl from 0-unstable-2026-11-20 to 0-unstable-2026-12-01.

Diff: https://github.com/antmicro/dts2repl/compare/40e95a3b4f23...e0c6e26ef925

- RISC-V and Andes: numeric `reg-offset`/`reg-shift`, standalone RISC-V machine timers, Andes PLIC and PLMT models, privileged architecture version from the DT, SPI NOR node address fix.
- SiLabs: SiXG301 peripheral mappings and overlay; xG24 and xG26 use `SiLabs_USART_0` and `SiLabs_GPIO_3`.

No CLI or dependency changes. The generated `.repl` changes only for Andes/RISC-V and SiLabs boards. The new model types (`SiLabs_USART_0`, `SiLabs_GPIO_3`, `AndesNCEPLIC100`, `RiscVMachineTimer`) exist in Renode 1.17.1.

Smoke test: `dts2repl --help`, and a small Cortex-M4 DTS gives byte-identical `.repl` output with the old and new builds.

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Claude Code (claude-opus-5-5) did the update, the tests, and drafted this description. The commit has an `Assisted-by:` trailer.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596188
base-commit: 271a8d90941a204ec3998f85066e46ea42282fa2
