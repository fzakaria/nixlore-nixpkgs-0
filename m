From: "Seeker0472" <Seeker0472@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taskchampion-sync-server: fix build with system SQLite and zstd
Date: Mon, 09 Nov 2026 07:32:02 +0000
Message-ID: <585293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585293
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Cargo setup hook now requires `libsqlite3-sys` and `zstd-sys` to use system libraries. Add SQLite, zstd, and `pkg-config` so their build scripts can discover those libraries without disabling the system-library policy.

Related: #570940, #570944; system-library migration: #537108.

Validation:
- Built `taskchampion-sync-server` on x86_64-linux with the Nix sandbox enabled; all 85 Rust unit/integration/doc tests passed.
- `taskchampion-sync-server --version` succeeded, and the executable links to Nixpkgs SQLite and zstd.
- The existing Taskchampion/Taskwarrior synchronization test passed using QEMU VMs, together with the companion Taskwarrior SQLite fix in #585295. The original nspawn runner requires the `uid-range` feature unavailable on this builder; the VM harness reuses its machine configurations and test script.
- Derivation evaluation passed on aarch64-linux and aarch64-darwin; those platforms were not built.

Assisted by Codex (GPT-6), also disclosed in the commit trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585293
base-commit: f08b12ac18af07d642f575d3fd5c6d72b16f0cde
