From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.cuda_nvcc: use our own nvcc.profile
Date: Fri, 05 Dec 2025 02:03:24 +0000
Message-ID: <467976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467976
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> AI disclosure: this PR's latest revision (the PATH fix and the `nvcc-own-tools` test) and this description were written with Claude Code (an AI assistant). The commit carries an `Assisted-by:` trailer.

Patching the `nvcc.profile` given by NVIDIA is error-prone and complicated (lots of escaping interpolation). Instead, we should just replace it with one we create. It's cleaner, easier to maintain, and less likely to have bugs introduced by templating.

The profile prepends NVCC's own `bin` and `nvvm/bin` directories to `PATH` (`+=`, as NVIDIA's profile does), unquoted, because NVCC interprets these values literally. A new `cuda_nvcc.tests.nvcc-own-tools` test puts a failing `cudafe++` first on the caller's `PATH` and checks that NVCC runs its own; it fails (exit 42) when the entries are appended instead.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin (no longer supported by Nixpkgs 26.11)
  - [ ] aarch64-darwin (evaluated only: `cuda_nvcc` is Linux-only, `meta.available = false`)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`: all 14 `cudaPackages.cuda_nvcc.tests` (including `nvcc-empty-environment` and the new `nvcc-own-tools`), plus `cuda_nvcc`, `saxpy` and `nccl`, with `cudaCapabilities = [ "8.9" ]` on x86_64-linux and `[ "12.1" ]` on aarch64-linux (sbsa). The aarch64-linux build is of this commit merged into master 2f3f4695; the x86_64-linux build is of this commit on master cae8edc (no `cuda_nvcc` changes between the two).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/467976
base-commit: 8515024812825be7775996766ffcbf97f8f3303b
