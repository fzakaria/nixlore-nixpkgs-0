From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] {intel-compute-runtime{,-legacy1},intel-graphics-compiler}: drop; opencl-clang: 15.0.1 -> 21.1.0
Date: Thu, 04 Sep 2025 23:19:16 +0000
Message-ID: <440272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440272
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per [the upstream issue], Intel only added support for LLVM 16 this January, and had not even moved their production builds to LLVM 15 at that point. LLVM 20 was out by then, LLVM 16 was almost 2 years old, and LLVM 15 was almost 3½ years old. That’s not a sustainable pace of development given LLVM’s support windows; even the latest Debian stable release only ships LLVM ≥ 17.

[the upstream issue]: <https://github.com/intel/intel-graphics-compiler/issues/289>

A comment from July 2024 says:

> We are committed to bringing IGC to latest LLVM versions, and we are implementing a much more robust LLVM upgrade processes to accelerate new versions integration. Until new processes are in place, we are also working on LLVM 16 build compatibility in parallel.
> We are expecting IGC to be LLVM 16 compatible mid-August, according to experience from previous versions. Also as in previous efforts, we will follow this with fixes to functional/performance quality of the compiler which should happen much faster given new processes.

Sadly, the quoted deadline for LLVM 16 ended up slipping by half a year, and they only switched their production builds to LLVM 15 in April. Their claimed LLVM 16 support also depends on [reverting an upstream commit] relating to the opaque pointers transition.

[reverting an upstream commit]: <https://github.com/intel/intel-graphics-compiler/blob/c1d34755f1864409fa1f985aee6a741f9053e152/external/llvm/releases/16.0.0/patches_external/Reapply_hasSetOpaquePointersValue.patch>

Hopefully, their stated commitment means this will improve at some point and they’ll keep up with the LLVMs we ship. For now, I think dropping is more friendly to users than marking the packages broken, as it means we can point them to Mesa’s Rusticl implementation as an alternative. The legacy version will presumably never get LLVM updates, anyway.

We can, at least, bump `opencl-clang` to the latest LLVM, and the corresponding `spirv-{headers,tools}` bump to unblock `spirv-llvm-translator` will be required (because of Mesa) for the upcoming LLVM 21 default in <https://github.com/NixOS/nixpkgs/pull/407738>.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/440272
base-commit: 63e18a8927cb5b2ee5f1937caf065bfd6b209e79
