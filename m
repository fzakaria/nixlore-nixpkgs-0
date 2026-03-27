From: "frozolotl" <frozolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blender: fix segfault when using both HIP and OSL
Date: Fri, 27 Mar 2026 16:35:48 +0000
Message-ID: <504149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504149
X-GitHub-Login: frozolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes an issue where enabling both ROCm and OpenShadingLanguage in Blender causes Blender to crash when performing a Cycles render.

Blender `dlopen`s HIP, which is dynamically linked to `rocm-comgr`, which in turn links ROCm's libLLVM.
But then, Blender dynamically links OpenShadingLanguage, which links libLLVM 19.
And so, when HIP is invoked, it transitively calls ROCm's libLLVM, which then—due to symbol conflicts—calls functions in libLLVM 19.
One of those functions then dereferences a null pointer, causing a segfault in the process.

Switching out `dlopen` with `dlmopen` separates the namespaces of the two libLLVMs, fixing the issue.

If anyone wants to find a better solution, I'll mention that simply using the same version of LLVM for both ROCm and OpenShadingLanguage causes different issues because then libLLVM is initialized twice.

The bug was also mentioned in https://github.com/NixOS/nixpkgs/pull/502842.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/504149
base-commit: f5f805f6eb51148d2d196769993397abb80ee11e
