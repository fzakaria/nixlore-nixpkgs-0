From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nvidia-container-toolkit: 1.19.1 -> 1.20.1
Date: Sat, 19 Sep 2026 09:15:12 +0000
Message-ID: <564848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564848
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update NVIDIA Container Toolkit from 1.19.1 to 1.20.1. Release notes:
- https://github.com/NVIDIA/nvidia-container-toolkit/releases/tag/v1.20.0
- https://github.com/NVIDIA/nvidia-container-toolkit/releases/tag/v1.20.1

Supersedes https://github.com/NixOS/nixpkgs/pull/552503 and https://github.com/NixOS/nixpkgs/pull/552504

Other changes:
- Removes the unused `makeWrapper` input, updates references following the migration from GitLab to GitHub, updates comments regarding ldflags, and simplifies the construction of skipped tests.
- Keeps `libnvidia-container` at 1.20.0 because upstream has not published a 1.20.1 source tag, and the official 1.20.1 binary packages were built from the 1.20.0 tag.
- Preserves the upstream `libnvidia-container` compiler flags by passing `WITH_TIRPC` through `NIX_CFLAGS_COMPILE`. This restores upstream's `-fplan9-extensions` and makes `0003-nvc-fix-struct-declaration.patch` unnecessary.

Assisted by OpenAI Codex (GPT-5.6 Sol)

I'll run nixpkgs-review later and will comment with the results. No tests on real CUDA hardware have been performed yet.

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564848
base-commit: 1613e472ad9077812d74c56ea0dfd442be2872ae
