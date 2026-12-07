From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: disable V8 Maglev on riscv64
Date: Mon, 07 Dec 2026 10:26:56 +0000
Message-ID: <598695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598695
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix cross compilation on riscv64.
```
nodejs-slim-riscv64-unknown-linux-gnu> FAILED: [code=1] mksnapshot
nodejs-slim-riscv64-unknown-linux-gnu> /nix/store/qvlh8lwd5vrsfv24asqf0j233fax35q5-riscv64-unknown-linux-gnu-binutils-2.46/bin/riscv64-unknown-linux-gnu-ld.bfd: obj/tools/v8_gypfiles/../../deps/v8/src/maglev/riscv/v8_base_without_compiler.maglev-ir-riscv.o: in function `v8::internal::maglev::Float64Min::GenerateCode(v8::internal::maglev::MaglevAssembler*, v8::internal::maglev::ProcessingState const&)':
nodejs-slim-riscv64-unknown-linux-gnu> maglev-ir-riscv.cc:(.text._ZN2v88internal6maglev10Float64Min12GenerateCodeEPNS1_15MaglevAssemblerERKNS1_15ProcessingStateE+0x22): undefined reference to `void v8::internal::MacroAssembler::FloatMinMaxHelper<double>(v8::internal::FPURegister, v8::internal::FPURegister, v8::internal::FPURegister, v8::internal::MaxMinKind)'
nodejs-slim-riscv64-unknown-linux-gnu> maglev-ir-riscv.cc:(.text._ZN2v88internal6maglev10Float64Max12GenerateCodeEPNS1_15MaglevAssemblerERKNS1_15ProcessingStateE+0x22): undefined reference to `void v8::internal::MacroAssembler::FloatMinMaxHelper<double>(v8::internal::FPURegister, v8::internal::FPURegister, v8::internal::FPURegister, v8::internal::MaxMinKind)'
nodejs-slim-riscv64-unknown-linux-gnu> collect2: error: ld returned 1 exit status
nodejs-slim-riscv64-unknown-linux-gnu> ninja: build stopped: subcommand failed.
nodejs-slim-riscv64-unknown-linux-gnu> make: *** [Makefile:161: node] Error 1
```
Upstream log showing the same failure: <https://unofficial-builds.nodejs.org/logs/202610281705-v26.13.0/riscv64.log>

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
GitHub: https://github.com/NixOS/nixpkgs/pull/598695
base-commit: 09a32ca73feeb148758995f6617770490bb7b48a
