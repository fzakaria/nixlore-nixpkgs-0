From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jcode: init at 0.99.1
Date: Sat, 07 Nov 2026 07:29:59 +0000
Message-ID: <584320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584320
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jcode is a coding agent harness written in Rust, built for heavy multi-agent development workflows. It provides a terminal UI, an agent client protocol (ACP) adapter, a background daemon and single-shot/`repl` modes.

This adds `pkgs.by-name.jc.jcode`, which packages the upstream prebuilt release binaries for Linux and macOS on x86_64 and aarch64. The prebuilt archives are used instead of building from source because upstream is a large Rust workspace with a heavy dependency tree.

Upstream release archives do not have a uniform layout: the x86_64-linux archive contains a launcher script next to the real ELF binary, while every other archive contains the binary alone. The binary is therefore located by inspecting its ELF/Mach-O magic bytes rather than by file name.

Anonymous usage telemetry is disabled by default in the wrapper, so that using the package does not opt users into collecting statistics.

Upstream homepage: https://github.com/1jehuang/jcode

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584320
base-commit: 41d11e1b44cd563a582376e8f9602e393a2dabf3
