From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] rocmPackages: clean up, reduce closure sizes
Date: Sun, 21 Sep 2025 05:21:39 +0000
Message-ID: <444860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444860
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure size before:
```
/nix/store/9ais8l1ld6dgywsg9is3nxjj0xnayyh6-clr-6.4.3    6.4G
```
Closure size after:
```
/nix/store/p07lwzvwrqjwhx8qys00r3lbmh056mw9-clr-6.4.3    835.3M
```
---

Some ROCm packages had unnecessary git dependencies, mostly for CMakeLists that were doing find_package(Git REQUIRED) that have now been dropped upstream.

rocprofiler used to require libsystemd [but no longer does](https://github.com/ROCm/rocprofiler/blob/60c17f9bc7c654946f15eb5a97ba4bb99d866679/CHANGELOG.md?plain=1#L363)

rocblas still insists on a git but swap it for gitMinimal.

various packages relied on the `rocm-merged-llvm` symlinkJoin in rocmPackages.llvm. This has been destroyed and direct deps plus occasional path patching have been applied instead.

rocm's llvm toolchain that it needs at runtime no longer has refs to unneeded at runtime libllvm/libclang static libraries that took up well over a gigabyte.

rocm's llvm toolchain no longer includes `clang-tools-extra`. no need for `clang-tidy` or `clangd` at runtime.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/444860
base-commit: 9bea8d594d489c2909e7f00bb5aef9e9c31dd241
