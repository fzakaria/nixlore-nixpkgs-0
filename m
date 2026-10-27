From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.libcublas: use CUDA's stubs and pkg-config file for patch releases
Date: Tue, 27 Oct 2026 19:11:56 +0000
Message-ID: <579755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579755
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Standalone cuBLAS releases are archives of the CUDA release they patch, just without `lib/stubs` and `pkg-config/`.

Now we copy them from CUDA's archive instead of generating them.

Assisted-by: Claude Opus 5.5

## on master
```bash
$ nix-build --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; }' -A cudaPackages_13_4.libcublas.stubs
/nix/store/q8gclc8518d8zqh37mznxy3r6z6a2blq-cuda13.4-libcublas-13.8.2.12-stubs

$ sha256sum result-stubs/lib/stubs/*
07f05b23fc0be97e2b3b2026a6b961add273f4dd1e930d09adfa2433cb83445d  result-stubs/lib/stubs/libcublasLt.so
5b7f8c9f9df24032ede822a631b64ab815ba82804c73fbfd1ca3ff198f65014e  result-stubs/lib/stubs/libcublas.so
```
## on PR's branch
```bash
$ nix-build --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; }' -A cudaPackages_13_4.libcublas.stubs
/nix/store/wixf4wvqyblnhfczcwd1q8k146dw0ca9-cuda13.4-libcublas-13.8.2.12-stubs

$ sha256sum result-stubs/lib/stubs/*
e1169334d460af349ce716bed98f4287e735717b17fb319c80cffec151f73723  result-stubs/lib/stubs/libcublasLt.so
9e85abbf1c2f46121203623002eb630475d748461f9757f9ede7325488592254  result-stubs/lib/stubs/libcublas.so
```
## from before #574103
```bash
$ nix-build https://github.com/NixOS/nixpkgs/archive/e82e6e6c470d.tar.gz --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; }' -A cudaPackages_13_4.libcublas.stubs
/nix/store/fid48926bbw8xk7mfbpb6hpxbh0i0a3j-cuda13.4-libcublas-13.8.0.4-stubs

$ sha256sum result-stubs/lib/stubs/*
e1169334d460af349ce716bed98f4287e735717b17fb319c80cffec151f73723  result-stubs/lib/stubs/libcublasLt.so
9e85abbf1c2f46121203623002eb630475d748461f9757f9ede7325488592254  result-stubs/lib/stubs/libcublas.so
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
```bash
$ nix-build --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; }' -A cudaPackages_13_4.libcublas.all
/nix/store/ndqnrb917y1qw1czqvm68yyf3krpk2a4-cuda13.4-libcublas-13.8.2.12
/nix/store/lj095g370lsdgyrxp902s0wdpsbzb55h-cuda13.4-libcublas-13.8.2.12-dev
/nix/store/k33ra0jcq9b4m1asq5fa7f6xmrzb4z4y-cuda13.4-libcublas-13.8.2.12-include
/nix/store/sv22ya4s22j5pjg6c1qrmi7zws024h5g-cuda13.4-libcublas-13.8.2.12-lib
/nix/store/7rc2r1qwlsfgymsk06nyrp678xhqg6n5-cuda13.4-libcublas-13.8.2.12-static
/nix/store/wixf4wvqyblnhfczcwd1q8k146dw0ca9-cuda13.4-libcublas-13.8.2.12-stubs
```
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ nix shell nixpkgs#binutils

$ diff <(nm -D --defined-only result-stubs/lib/stubs/libcublas.so | cut -d" " -f2-) <(nm -D --defined-only result-lib/lib/libcublas.so | cut -d" " -f2-) && echo "same, $(nm -D --defined-only result-lib/lib/libcublas.so | wc -l) exports"
same, 757 exports

$ diff <(nm -D --defined-only result-stubs/lib/stubs/libcublasLt.so | cut -d" " -f2-) <(nm -D --defined-only result-lib/lib/libcublasLt.so | cut -d" " -f2-) && echo "same, $(nm -D --defined-only result-lib/lib/libcublasLt.so | wc -l) exports"
same, 223 exports

$ cat result-dev/share/pkgconfig/cublas-13.4.pc
cudaroot=/nix/store/lj095g370lsdgyrxp902s0wdpsbzb55h-cuda13.4-libcublas-13.8.2.12-dev
libdir=/nix/store/sv22ya4s22j5pjg6c1qrmi7zws024h5g-cuda13.4-libcublas-13.8.2.12-lib/lib
includedir=/nix/store/k33ra0jcq9b4m1asq5fa7f6xmrzb4z4y-cuda13.4-libcublas-13.8.2.12-include/include

Name: cublas
Description: CUDA Basic Linear Algebra Subprograms
Version: 13.4
Libs: -L${libdir} -lcublas
Cflags: -I${includedir}

```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579755
base-commit: de60a9a8d3358ad806941cd9f855f460a227b4b8
