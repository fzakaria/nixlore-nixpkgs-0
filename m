From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.cccl: backport cuda::make_tma_descriptor fix
Date: Tue, 13 Oct 2026 05:09:34 +0000
Message-ID: <573489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573489
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports NVIDIA/cccl#10546 (`c95095c8`, in CCCL 3.5.0) to CUDA 13.4's CCCL 3.3.4.

`cuda::make_tma_descriptor` (`<cuda/tma>`) reverses the box sizes into driver order (innermost first), then checks `__box_sizes_output[__rank - 1]`, the *outermost* dimension, against the 16-byte requirement of `tma_interleave_layout::none`. So it:
- rejects valid descriptors whose outermost box dimension isn't a multiple of 16 bytes, for example float32 box `(1, 2, 2, 2, 8)`: `tma_interleave_layout::none requires box_sizes innermost dimension (box_sizes[__rank - 1]) in bytes to be a multiple of 16`;
- accepts invalid descriptors whose innermost dimension isn't.

I found this enabling cuda-core's CCCL-based TMA path (see #573466, which ends up disabling that path, as upstream did). The upstream commit also turns a device-accessibility check into an assertion and adds a check that the innermost stride is 1.

**Scope:**
- The commit applies cleanly only to CUDA 13.4's CCCL, so the patch is limited to `cudaAtLeast "13.4" && cudaOlder "13.5"`.
- On CUDA 13.2 and 13.3, the first hunk doesn't apply (`std::` vs `::std::`) and the second needs fuzz 2, so I left those package sets alone.
- CUDA 13.0 and 13.1 don't ship `make_tma_descriptor`.

This changes CCCL's output, so it rebuilds everything that uses CCCL.

## Things done

- Built on platform:
  - [x] x86_64-linux (`config.cudaSupport = true;`, on a remote builder: `cccl` only)
  - [x] aarch64-linux (`config.cudaSupport = true;`: `cudaPackages_13_2.cccl`, `cudaPackages_13_3.cccl`, `cudaPackages_13_4.cccl`)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - On a GB10 (SM 12.1, driver 615.71.09), a small program calling `cuda::make_tma_descriptor`:
    - a float32 5-D tensor `(2, 4, 4, 4, 8)` with box `(1, 2, 2, 2, 8)`: rejected with the error above against the unpatched 13.4 headers, accepted with this change;
    - a 2-D box `(8, 2)`, whose innermost dimension is 8 bytes: rejected with this change.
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

This change and PR description were prepared with Claude Code (Claude Opus 5.5).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573489
base-commit: 6b60f9a36961645ff43059bcd8ab220153ef5e6f
