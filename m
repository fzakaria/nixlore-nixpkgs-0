From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.libnvshmem: 3.6.5-0 -> 3.7.2-0
Date: Mon, 12 Oct 2026 04:32:44 +0000
Message-ID: <573069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573069
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `cudaPackages.libnvshmem` from 3.6.5-0 to 3.7.2-0.

Changelog: https://github.com/NVIDIA/nvshmem/releases/tag/v3.7.2-0 (3.7.0 adds TMA-backed NVLink put/get, the GPUNetIO transport, `nvshmemx_flush`, CFT logical endpoints, and floating-point atomic add; 3.7.1 and 3.7.2 are bug fixes).

No expression changes were needed beyond the version and hash: the `CXX_STANDARD 11` substitution loop in `postPatch` simply finds nothing to patch in 3.7.2, and the install still produces the `changelog`, `git_commit.txt`, `License.txt` and `version.txt` files `postInstall` moves.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux (with `config.cudaSupport = true; config.cudaCapabilities = [ "12.1a" ];`, CUDA 13.4)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `nvshmem-info -a` on a GB10 (DGX Spark) reports `NVSHMEM v3.7.2`, CUDA API/driver 13040, with IBGDA, libfabric, MPI, PMIx, UCX and NCCL support enabled.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

This change and PR description were prepared with Claude Code (Claude Opus 5.5); the commit carries an `Assisted-by:` trailer. Opened as a draft pending my own review.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573069
base-commit: 309869d5b1c66e93d700a38d42528a59e8bfacb6
