From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] onnxruntime: 1.27.1 -> 1.30.0
Date: Thu, 01 Oct 2026 18:23:57 +0000
Message-ID: <569116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569116
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #547208 (1.27.1 -> 1.28.0), going straight to the latest release.

Packaging changes beyond the version and hash bumps:

- **cpuinfo is now vendored.** 1.30 no longer accepts a system cpuinfo (`FIND_PACKAGE_ARGS` was dropped from its FetchContent declaration). It also calls `cpuinfo_deinitialize()` and relies on refcounting semantics from the unmerged pytorch/cpuinfo#400, which upstream applies as a patch to its pinned cpuinfo revision. FetchContent skips `PATCH_COMMAND` when a source directory is pre-populated, so this PR passes upstream's pinned revision through `applyPatches` with the same patches upstream applies: the sysfs fallback on Linux and the refcounting patch everywhere. The `cpuinfo` input is dropped since it is no longer used.
- **DeepGEMM source for CUDA builds.** 1.30 fetches DeepGEMM whenever the CUDA build targets sm90 or newer, which the default CUDA capabilities include.
- **onnx** 1.21.0 -> 1.22.0 and **cutlass** 4.4.2 -> 4.7.0, matching upstream's `cmake/deps.txt`.

The existing patches all still apply. The comment on the ShardedMoE patch now points at microsoft/onnxruntime#31191, since the previously linked microsoft/onnxruntime#31139 was closed unmerged.

Not built: CUDA (evaluates only), ROCm, and x86_64-linux. aarch64-linux was built with the OpenVINO provider (enabled by default on Linux), but tests are disabled on that platform.

This PR was prepared with Claude Code (Claude Opus 5.5), which made the changes, ran the builds, and drafted this description. I reviewed the diff and the results.

## Things done

Diff: https://github.com/microsoft/onnxruntime/compare/v1.27.1...v1.30.0
Changelog: https://github.com/microsoft/onnxruntime/releases/tag/v1.30.0

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569116
base-commit: ff7ddf2da92f07589d28c082701500a3a666a20c
