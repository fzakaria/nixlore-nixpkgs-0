From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] intel-llvm: 7.1.1 -> 7.2.0
Date: Sat, 24 Oct 2026 22:14:40 +0000
Message-ID: <578539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates intel-llvm to the next version.
This also includes a commit to fix intel-llvm's SYCL driver and a commit to avoid building the HTML docs.

Changelog: https://github.com/intel/llvm/releases/tag/v7.2.0

The primary patch does the following:

- Rebase gnu-install-dirs.patch
- Drop the compiler-rt linux/scc.h backport, which is included now
- Drop the upstreamed libclc rename workaround
- FetchEmhash.cmake no longer copies files, so it doesn't need NO_SOURCE_PERMISSIONS
- Avoid defining _LIBCPP_HARDENING_MODE twice (fixes -Werror compilation error)
- Links to SYCL runtime by absolute path (they're installed in the `lib` output)
- Fixes the SYCL IPC headers to compile in C++20 mode

This is the first PR of many to get pytorch's XPU backend working in nixpkgs.

Note: This PR is rebased on top of https://github.com/NixOS/nixpkgs/pull/578908 -- merge that first

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578539
base-commit: 0470df609861fede4cec47148a001f04513bdabc
