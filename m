From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Tue, 17 Nov 2026 20:16:44 +0000
Message-ID: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Triton 3.9 rejects indexing rank-0 tensors with [None, :]. aotriton's composed_offs_1d returns scalar 0 for zero-sized head-dimension slices, so common head_dim=128 kernels fail with "too many indices for tensor of rank 0".

Backport the upstream fix from ROCm/aotriton commit fb3d39078c18.

Upgrading aotriton instead is not currently practical:

* 0.13b still has the broken composed_offs_1d;
* 0.14.x adds a hard requirement on FlyDSL while still having the bug;
* 0.15b, the first release with the fix, requires a FlyDSL compiler wheel built against a pinned ROCm LLVM fork plus a FlyDSL kernel checkout.

There are two ways to satisfy the FlyDSL dependency, and both are closed:

1. **Use the published FlyDSL wheel.** This does not require FlyDSL in Nixpkgs. But, upstream says that the wheel at the version aotriton pins was built with a bad LLVM and can miscompile kernels. [1]
2. **Build FlyDSL ourselves against the pinned ROCm LLVM.** But this requires someone to package FlyDSL in Nixpkgs, including its LLVM/MLIR dependency.

[1]: https://github.com/ROCm/aotriton/blob/ebcd732348ed216d98e71a18c0ae341c7742a935/CMakeLists.txt#L225-L254

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589629
base-commit: 6b93cd12c87540c01762ba068f30928f4f916954
