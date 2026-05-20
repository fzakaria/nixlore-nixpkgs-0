From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpu-burn: support multiple capabilities
Date: Wed, 20 May 2026 05:11:12 +0000
Message-ID: <522144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522144
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As title.

Patch is vendored from upstream PR: https://github.com/wilicc/gpu-burn/pull/148.

As a followup, it's concerning that NVCC throws a fatal error when specifying family feature sets with a baseline feature set. Perhaps that's by design? Either way, we shouldn't progress beyond eval if we can catch it there. Warrants further investigation.
```console
$ nix build -f . --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "11.0f" ]; cudaForwardCompat = false; }' --argstr system aarch64-linux cudaPackages_13_2.pkgs.gpu-burn
$ nix build -f . --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "11.0a" ]; cudaForwardCompat = false; }' --argstr system aarch64-linux cudaPackages_13_2.pkgs.gpu-burn
$ nix build -f . --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "11.0f" "11.0a" ]; cudaForwardCompat = false; }' --argstr system aarch64-linux cudaPackages_13_2.pkgs.gpu-burn
$ nix build -f . --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "11.0a" "11.0f" ]; cudaForwardCompat = false; }' --argstr system aarch64-linux cudaPackages_13_2.pkgs.gpu-burn
$ nix build -f . --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "11.0" "11.0a" ]; cudaForwardCompat = false; }' --argstr system aarch64-linux cudaPackages_13_2.pkgs.gpu-burn
$ nix build -f . --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "11.0" "11.0f" ]; cudaForwardCompat = false; }' --argstr system aarch64-linux cudaPackages_13_2.pkgs.gpu-burn
error: Cannot build '/nix/store/7l73rydzsjiwm3q820rnl49gwvq0v0yb-gpu-burn-0-unstable-2025-11-04.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/qcyxbw4wzvg568172072gx4vj155c9iy-gpu-burn-0-unstable-2025-11-04
       Last 25 log lines:
       > source: added removeStubsFromRunpathHookRegistration to prePhases
       > Sourcing fix-elf-files.sh
       > Running phase: removeStubsFromRunpathHookRegistration
       > removeStubsFromRunpathHookRegistration: discovered 'autoFixElfFiles addDriverRunpath' in postFixupHooks; this hook should be unnecessary when linking against stub files!
       > removeStubsFromRunpathHookRegistration: added removeStubsFromRunpath to postFixupHooks
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/h8xmclnv8zi78wx79miwsh12vydjs6lb-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/9p9a72xaki020dv2npiywpl2b8cj8zv3-0001-Emit-compare.fatbin-and-make-arch-compute_X-conditio.patch
       > patching file Dockerfile
       > patching file Makefile
       > patching file README.md
       > patching file gpu-burn.8
       > patching file gpu_burn-drv.cpp
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Executing setupCUDAToolkitCompilers
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash CUDAPATH=/nix/store/i5pj44qbrargivqx3cl5i55gd0xgb771-cuda13.2-cuda_cudart-13.2.51 IS_JETSON=true COMPUTE=
       > g++ -O3 -Wno-unused-result -I/nix/store/i5pj44qbrargivqx3cl5i55gd0xgb771-cuda13.2-cuda_cudart-13.2.51/include -std=c++11 -DIS_JETSON=true -c gpu_burn-drv.cpp
       > PATH="/nix/store/rg2kcim8kk5igq2mb71cy951bmm7cm0x-cuda13.2-cuda_nvcc-13.2.51/bin:/nix/store/56dima09js5zsyxi3dhnkrhkffm3padq-patchelf-0.15.2/bin:/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin:/nix/store/ss8q6dq4j6wq2nx1sja1w76xh36jdpnf-gcc-15.2.0/bin:/nix/store/aykwmpgd6gkncw8vkxx9m2sl43kw7fgc-glibc-2.42-51-bin/bin:/nix/store/f03gf7yy36rlr9n1wkblvikq12a3hg6c-coreutils-9.10/bin:/nix/store/l55jb1md1wniv3y2lxk3ygd3picxy6df-binutils-wrapper-2.44/bin:/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin:/nix/store/f03gf7yy36rlr9n1wkblvikq12a3hg6c-coreutils-9.10/bin:/nix/store/y9vr3s3grrbzsqx5p17ykls2hpx941yx-findutils-4.10.0/bin:/nix/store/g3ajbl1clfw1x9xd819fs025chp09b0k-diffutils-3.12/bin:/nix/store/h6b6hd5zrd460779nvb6vphjw9x6lpdw-gnused-4.9/bin:/nix/store/cl5dx515i81xljb5197g2lswr74i07jn-gnugrep-3.12/bin:/nix/store/rzgfpccg7p882144kakc4b4mxv95zg3q-gawk-5.3.2/bin:/nix/store/492i29l9ipq710r3ngwmwgmgbsvj4l47-gnutar-1.35/bin:/nix/store/gr9irlci6q5grw5yghjm6g6xyp3rffhz-gzip-1.14/bin:/nix/store/psxpqil9qcv8k92yv7fds9crys7abjl9-bzip2-1.0.8-bin/bin:/nix/store/1h2wn0fqqdgi7svxd078yw9yg715p6sw-gnumake-4.4.1/bin:/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin:/nix/store/f0y2psw43gfbawfhqlq2rfa718p7cylj-patch-2.8/bin:/nix/store/lm0qx39b4k0329wbrl15icqc6yn19yhf-xz-5.8.2-bin/bin:/nix/store/010a064xk008s2i1vr1pqannf15hiqxw-file-5.45/bin::." /nix/store/rg2kcim8kk5igq2mb71cy951bmm7cm0x-cuda13.2-cuda_nvcc-13.2.51/bin/nvcc -gencode=arch=compute_110,code=sm_110 -gencode=arch=compute_110f,code=sm_110f -I/nix/store/i5pj44qbrargivqx3cl5i55gd0xgb771-cuda13.2-cuda_cudart-13.2.51/include -fatbin compare.cu -o compare.fatbin
       > nvcc fatal   : The same GPU code (`sm_110f`) generated for non family-specific and family-specific GPU arch
       > make: *** [Makefile:50: compare.fatbin] Error 1
       For full logs, run:
         nix log /nix/store/7l73rydzsjiwm3q820rnl49gwvq0v0yb-gpu-burn-0-unstable-2025-11-04.drv
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/522144
base-commit: e72912dc31edae89f04a12982c684f9652c95348
