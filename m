From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] various: fix fix sema-unused-def-lambda-witharg-formal errors, fix libboost breakage in sonic-pi
Date: Tue, 19 May 2026 13:12:13 +0000
Message-ID: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request primarily refactors several Nix package definitions to improve maintainability, correctness, and cross-platform compatibility. The changes focus on cleaning up argument handling, ensuring the correct dependencies are used (especially for wrapped binaries and static libraries), and fixing platform-specific issues. Additionally, some logic is added or improved to ensure packages build and run correctly on the intended platforms.

**Dependency and Build Input Handling:**

* Refactored `pkgs/by-name/ac/acl2/package.nix` to use a wrapped version of `sbcl` with increased dynamic space size, ensuring the correct binary is used throughout the build process. (`sbclWrapped` replaces direct `sbcl` usage in build inputs and make flags).

* Updated `pkgs/by-name/mm/mmseqs2/package.nix` to use a statically linked `zstd` library by overriding the default with `enableStatic = true`, ensuring compatibility with the build requirements.

* Changed `pkgs/by-name/on/onetbb/package.nix` to always use a version of `hwloc` with CUDA support disabled, preventing unnecessary rebuilds and improving consistency.

**Platform and Cross-Compilation Improvements:**

* Improved cross-compilation logic in `pkgs/by-name/pr/procmail/package.nix` by introducing `effectiveStdenv` and ensuring all references use it instead of the default `stdenv`, fixing build and install steps for cross-platform builds.

**Component Filtering and Permissions:**

* Enhanced `pkgs/by-name/go/google-cloud-sdk/components.nix` to filter out unsupported components based on the current host platform before attribute conversion, and fixed permissions after unpacking, ensuring only compatible components are included and build artifacts have correct permissions.

**Other Notable Cleanups:**

* Updated `pkgs/by-name/so/sonic-pi/package.nix` to consistently use a `rubyWithPackages` wrapper, added a missing Ruby package, and fixed CMake configuration for Boost 1.89.0 compatibility. Also removed the `broken = true` flag, potentially enabling builds on supported platforms.

**Minor Argument and Attribute Cleanups:**

* Removed unused or redundant arguments from several package functions to simplify code and prevent accidental misuse.

* Added `dontFixup` handling in `pkgs/by-name/mi/mitm-cache/fetch.nix` to allow for more flexible build customization.

These changes collectively improve the reliability, maintainability, and portability of the affected packages.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521940
base-commit: ada97fa92b4793f60cb37a105f7544d4badf060f
