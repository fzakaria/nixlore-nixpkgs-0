From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] level-zero: 1.32.0 -> 1.34.0, intel-graphics-compiler: 2.40.13 -> 2.42.6, intel-compute-runtime: 26.31.39395.13 -> 26.40.40196.8
Date: Thu, 05 Nov 2026 08:11:03 +0000
Message-ID: <583509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583509
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This takes over #575234, and updates `intel-graphics-compiler` and `intel-compute-runtime` to their latest Releases. The `intel-compute-runtime` 26.40.40196.8 release notes list `intel-graphics-compiler` 2.42.6 and `level-zero` 1.34.0.

`level-zero` is updated because `intel-compute-runtime` 26.40 uses `ze_device_compiler_info_t` and `ze_ipc_phys_mem_handle_range_ext_desc_t`, which first appear in the 1.33.1 headers.

`intel-graphics-compiler` 2.42.6 defaults to LLVM 22.1.8, so LLVM moves from 17.0.6 to 22.1.8. A newer Release came out after #575234 with this default, so the flag suggested there is no longer needed. opencl-clang v22.1.4 is the revision in the release notes, and SPIRV-LLVM-Translator v22.1.7 is the first Release that contains the pinned commit. The two GCC 15 patches are dropped, and the build passes without them. opencl-clang no longer passes `-C0` to `git am`, so the substitution is updated.

The comment pointing at the revision table in `build_ubuntu.md` is dropped. That table now only lists branches such as `master`, and the actual revisions are in the release notes.

### Verification

Built `level-zero`, `intel-graphics-compiler` and `intel-compute-runtime` on x86_64-linux.

## AI disclosure

Claude Code with Opus 5.5 medium (Anthropic) drafted parts of this description. I reviewed and edited it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/583509
base-commit: ab9745b59ccc3d11ad10de50549bbc7a2dca12fe
