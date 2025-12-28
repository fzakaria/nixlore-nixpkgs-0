From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtorch-bin: add missing runtime dependencies
Date: Sun, 28 Dec 2025 00:24:16 +0000
Message-ID: <474676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474676
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, libtorch-bin was updated to version 2.9.0. While the package builds, packages that depend on CUDA functionality will fail at runtime with a linker error:
```
> dist/build/spec/spec: error while loading shared libraries: libcusparse.so.12: cannot open shared object file: No such file or directory
```
Building libtorch-bin with GPU support with the following shows some more details
```
$ nix-shell -E '
let
  pkgs = import <nixpkgs> {
    config = {
      allowUnfree = true;
      cudaSupport = true;
    };
  };
in
pkgs.mkShell {
  buildInputs = [ pkgs.libtorch-bin.dev ];
}'
```
Using ldd on the result yields:
```shell
$ ldd /nix/store/kiv1yfklihp5gahgcwwblaz3k7spmrlh-libtorch-2.9.0/lib/libtorch_cuda.so
	libcusparse.so.12 => not found
	libcufft.so.12 => not found
	libcurand.so.10 => not found 
```
but if we look at the logs for building libtorch-bin we can see that libcusparseLt is included but the others are not:
```
setting rpath for /nix/store/kiv1yfklihp5gahgcwwblaz3k7spmrlh-libtorch-2.9.0/lib/libcusparseLt-532b218b.so.0...
```
I'm not sure why this is the case but after searching upstream's issue tracker and browsing their source, I can't figure out why this is a problem to begin with.

Adding the dependencies to the RPATH seems to fix the issue though:
```
	libcusparse.so.12 => /nix/store/41k7hch27lpinrr3zk2a0igxl2yjk5x1-cuda13.0-libcusparse-12.6.3.3-lib/lib/libcusparse.so.12 (0x00007fa1d7e00000)
	libcufft.so.12 => /nix/store/xw6g9b51amkq1qawd7d55d8jc8ks75ci-cuda13.0-libcufft-12.0.0.61-lib/lib/libcufft.so.12 (0x00007fa1c6400000)
	libcurand.so.10 => /nix/store/rraqg80pni4d6wsfp0a44ka7c6rdixhg-cuda13.0-libcurand-10.4.0.35-lib/lib/libcurand.so.10 (0x00007fa1bdc00000)
```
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/474676
base-commit: 2b9409dbb0185b99bf3c37631e1d3ca9671bec96
