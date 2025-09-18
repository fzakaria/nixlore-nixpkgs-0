From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rocmPackages.llvm: use same LLVM version for bootstrap and override
Date: Thu, 18 Sep 2025 03:59:47 +0000
Message-ID: <443943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443943
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mixing and matching these doesn't work because LLVM bitcode isn't backwards compatible
When default `llvmPackages` moved to `llvmPackages_21` `rocm-device-libraries` started
to fail with errors like `Not a constant range list attribute (Producer: 'LLVM21.1.1' Reader: 'LLVM 19.0.0')`

This only worked before because `llvmPackages` happened to be 19 at time of merge of #427944, but #407738 got merged a day later :sweat_smile:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443943 --package rocmPackages.gfx906.miopen --package rocmPackages.gfx906.aotriton --package rocmPackages.clr --package rocmPackages.gfx906.hipblas --package rocmPackages.gfx906.rocsolver --package rocmPackages.gfx906.rccl --package rocmPackages.gfx906.rocmlir --package rocmPackages.gfx906.rocprofiler`
Commit: `1a954472e6b8705633953b2bd139c9b2747c3f08`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- rocmPackages.clr
- rocmPackages.clr.debug (rocmPackages.clr.debug.debug, rocmPackages.clr.debug.icd)
- rocmPackages.clr.icd (rocmPackages.clr.icd.debug, rocmPackages.clr.icd.icd)
- rocmPackages.gfx906.aotriton
- rocmPackages.gfx906.aotriton.debug (rocmPackages.gfx906.aotriton.debug.debug)
- rocmPackages.gfx906.hipblas
- rocmPackages.gfx906.miopen
- rocmPackages.gfx906.rccl
- rocmPackages.gfx906.rocmlir
- rocmPackages.gfx906.rocprofiler
- rocmPackages.gfx906.rocsolver

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] ~~aarch64-linux~~
  - [ ] ~~x86_64-darwin~~
  - [ ] ~~aarch64-darwin~~
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran **partial** `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/443943
base-commit: c70040a53e83bfe971d79e29d582fdf9f577fbd8
