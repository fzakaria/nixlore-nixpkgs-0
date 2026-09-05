From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] lldb: fix regressions from strictDeps and __structuredAttrs; cleanup
Date: Sat, 05 Sep 2026 00:55:42 +0000
Message-ID: <560068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560068
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few things got broken in lldb by https://github.com/NixOS/nixpkgs/pull/553112

- patches were not applied because of a nested list in the `patches` attribute
- python was not added to runtime dependencies, breaking lldb completely
- lua was not added to runtime dependencies, which built lldb without lua support

These are fixed. While at it, also did a few cleanups in the package, and added
build time checks that llvm --version doesn't crash plus that python and lua
scripting works.

See also https://github.com/NixOS/nixpkgs/pull/560071 for `mlir`.

Commits:
- **llvmPackages.lldb: add Python runtime dependency**
- **llvmPackages.lldb: restore Lua support**
- **llvmPackages.lldb: add version install check**
- **llvmPackages.lldb: check scripting support**
- **llvmPackages.lldb: clean up package expression**
- **llvmPackages_18.lldb: fix patch list**
- **llvmPackages.lldb: fix C++ test compiler flag**
- **llvmPackages.lldb-manpages: run install hooks**
- **llvmPackages.lldb-manpages: remove redundant attributes**

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560068
base-commit: 88d56abf1b8fb36ac9b8a423f94b602a9d0d85ec
