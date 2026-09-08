From: "AIBlizzard" <AIBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] hermes: init at 0.6.0
Date: Tue, 08 Sep 2026 13:22:44 +0000
Message-ID: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add **Hermes** 0.6.0, a self-hosted game stream host for Moonlight, Artemis and Hestia clients (repo `MrOz59/Hermes`) — a maintained fork of Sunshine with its own low-latency KMS/DRM capture path, so a distinct package rather than a duplicate of `sunshine`. Homepage: https://github.com/MrOz59/Hermes (GPL-3.0-only).

Adds:
- `pkgs.hermes` (CUDA off by default), auto-discovered via by-name.
- `pkgs.hermes-cuda`: NVIDIA variant (NVENC hardware encoding + NvFBC zero-copy frame capture), using the same `cudaSupport` idiom as `sunshine`, `btop` and `colmap`.
- `pkgs.hermes-kms` (+ `linuxPackages.*.hermes-kms`): Hermes-KMS 0.4.0, the DRM/KMS virtual display driver (zero-copy DMA-BUF scanout capture, EVDI alternative) — the Linux equivalent of the SudoVDA driver on Windows.
- `services.hermes` NixOS module (user service, udev rules, uinput, avahi, optional firewall ports, a `cap_sys_admin` wrapper for DRM/KMS capture, and optional installation of the `hermes-kms` kernel module).
- `nixos/tests/hermes.nix`: a NixOS module test, exposed as `hermes.passthru.tests.hermes`.

Notes:
- The executable is `bin/hermes`: v0.6.0's CMake sets `VERSION` on the `sunshine` target (which would install `sunshine-0.6.0`), so the target is renamed in `postPatch` to match the shipped `.desktop` file, the systemd unit and `SUNSHINE_EXECUTABLE_PATH`.
- Boost is pinned to `boost189` because upstream's CMake requires Boost EXACT 1.89.0 and otherwise falls back to a network `FetchContent` download; the nixpkgs default Boost is already 1.91.
- `SYSTEMD_SYSTEM_UNIT_INSTALL_DIR` is set explicitly because v0.6.0 installs two new privileged socket-activated broker *system* services (`hermes-kms-card-broker`, `hermes-session-broker`), and the directory is normally discovered via `find_package(Systemd)`, which the derivation removes.
- `hermes-kms` is marked `broken` on kernels older than 6.6: upstream CI builds it against Arch rolling and Ubuntu LTS kernels, and the driver uses modern DRM shmem/atomic APIs.

Verified on x86_64-linux: `nix build nixpkgs#hermes` (`bin/hermes` runs, `--version`/`--help` OK), `hermes-cuda` builds with `allowUnfree`, the `hermes-kms` module builds against `linuxPackages_latest`, and the NixOS module test passes in a KVM VM. The package is Linux-only (`meta.platforms = x86_64-linux, aarch64-linux`), the same declaration as the reference `sunshine` package; the nixpkgs CI `Build / aarch64-darwin: shell` job builds the repository's devShell on a darwin runner, not this package.

This contribution was prepared with the assistance of an LLM-based tool (Hermes Agent by Nous Research, model Qwen 3.8). The accountable human reviewer (NCBlizzard) reviewed every change and verified the builds and the module test before submission, per the automation/AI policy.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561261
base-commit: 1bbd282a79f6f67076b939b2f92b97919541db17
