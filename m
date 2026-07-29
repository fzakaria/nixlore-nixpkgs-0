From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onnxruntime
Date: Wed, 29 Jul 2026 11:15:01 +0000
Message-ID: <547055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547055
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

I think this error occured by building `onnxruntime-1.27.1` with `cudaSupport = true`.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos-cuda.org/build/632140

### Relevant log output

```console
error: Cannot build '/nix/store/0x9zpfqd7ili9n4fhskx99cdicap5zbs-cuda12.9-cudnn-frontend-1.25.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0
         /nix/store/ddjkhkk52w4flj5b208lw9ycqrlwajk5-cuda12.9-cudnn-frontend-1.25.0-legacy_samples
         /nix/store/r5qk0prxkd1qpgga9rvwcwgvd6xh3qdw-cuda12.9-cudnn-frontend-1.25.0-samples
         /nix/store/wps610qglywscmf0qmpjqkr5dffbxval-cuda12.9-cudnn-frontend-1.25.0-tests
       Last 25 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Executing setupCUDAToolkitCompilers
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0/share/doc/cudnn_frontend -DCMAKE_INSTALL_INFODIR=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0/lib -DCMAKE_STRIP=/nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/strip -DCMAKE_RANLIB=/nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/ranlib -DCMAKE_AR=/nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/2661vv433nr0cc73y4410vwsdda7fwx6-cuda12.9-cudnn-frontend-1.25.0 -DCUDNN_FRONTEND_BUILD_SAMPLES:BOOL=TRUE -DCUDNN_FRONTEND_BUILD_TESTS:BOOL=TRUE -DCUDA_HOST_COMPILER=/nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/c++ -DCMAKE_CUDA_HOST_COMPILER=/nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/c++ -DCUDAToolkit_INCLUDE_DIR=/nix/store/fnn12qc51zh7n4i8k4f7fsh2xwdpwqsl-cuda12.9-cuda_cudart-12.9.79/include\;/nix/store/0039bybz3cwl61rv72d66jd3v1xxy1ph-cuda12.9-libcublas-12.9.1.4-include/include\;/nix/store/j3cy9lngp1pjiszrdy5p7b0h5h3f2qpr-cuda12.9-cuda_cccl-12.9.27/include\;/nix/store/0jk2hlrvinxsm03shpmywz1wjzlgb7a2-cuda12.9-cuda_nvrtc-12.9.86-include/include\;/nix/store/fvb1s8kgbkd79ab4pb8vxax3z3vk764x-cuda12.9-cudnn-9.22.0.52-include/include -DCUDAToolkit_ROOT=/nix/store/fw4rwa76d1yi770zqwmi39n86lmm6y7c-cuda12.9-libcublas-12.9.1.4-dev\;/nix/store/fnn12qc51zh7n4i8k4f7fsh2xwdpwqsl-cuda12.9-cuda_cudart-12.9.79\;/nix/store/0039bybz3cwl61rv72d66jd3v1xxy1ph-cuda12.9-libcublas-12.9.1.4-include\;/nix/store/hjpmrj5l8x8sqg36r3bizmclibwixy1d-cuda12.9-cudnn-9.22.0.52-lib\;/nix/store/hyp23pz22qf450zc7kd6is2rwipxmg49-cuda12.9-cuda_nvrtc-12.9.86-dev\;/nix/store/j3cy9lngp1pjiszrdy5p7b0h5h3f2qpr-cuda12.9-cuda_cccl-12.9.27\;/nix/store/g0nb549sa03pjv7ns70sw4lngh9kd6jp-cuda12.9-cudnn-9.22.0.52-dev\;/nix/store/yf75n4rgm381yrnazsi73084s4bfnka3-cuda12.9-cuda_nvrtc-12.9.86-lib\;/nix/store/siysyl7rhja3p4xi28fdiim60zn1yy8m-cuda12.9-libcublas-12.9.1.4-lib\;/nix/store/0jk2hlrvinxsm03shpmywz1wjzlgb7a2-cuda12.9-cuda_nvrtc-12.9.86-include\;/nix/store/fvb1s8kgbkd79ab4pb8vxax3z3vk764x-cuda12.9-cudnn-9.22.0.52-include
       > -- The C compiler identification is GNU 14.4.0
       > -- The CXX compiler identification is GNU 14.4.0
       > -- Detecting C compiler ABI info
       > -- Detecting C compiler ABI info - done
       > -- Check for working C compiler: /nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/gcc - skipped
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/rpsmp0ppl4sgzddaf5i9qa50f0kfcz9p-gcc-wrapper-14.4.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > CMake Error at /nix/store/fsfnv7a0fbsxh6h7smx9phhp3f2nrx8j-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:911 (message):
       >   Could not find `nvcc` executable in path specified by variable
       >   CUDAToolkit_ROOT=/nix/store/fw4rwa76d1yi770zqwmi39n86lmm6y7c-cuda12.9-libcublas-12.9.1.4-dev/nix/store/fnn12qc51zh7n4i8k4f7fsh2xwdpwqsl-cuda12.9-cuda_cudart-12.9.79/nix/store/0039bybz3cwl61rv72d66jd3v1xxy1ph-cuda12.9-libcublas-12.9.1.4-include/nix/store/hjpmrj5l8x8sqg36r3bizmclibwixy1d-cuda12.9-cudnn-9.22.0.52-lib/nix/store/hyp23pz22qf450zc7kd6is2rwipxmg49-cuda12.9-cuda_nvrtc-12.9.86-dev/nix/store/j3cy9lngp1pjiszrdy5p7b0h5h3f2qpr-cuda12.9-cuda_cccl-12.9.27/nix/store/g0nb549sa03pjv7ns70sw4lngh9kd6jp-cuda12.9-cudnn-9.22.0.52-dev/nix/store/yf75n4rgm381yrnazsi73084s4bfnka3-cuda12.9-cuda_nvrtc-12.9.86-lib/nix/store/siysyl7rhja3p4xi28fdiim60zn1yy8m-cuda12.9-libcublas-12.9.1.4-lib/nix/store/0jk2hlrvinxsm03shpmywz1wjzlgb7a2-cuda12.9-cuda_nvrtc-12.9.86-include/nix/store/fvb1s8kgbkd79ab4pb8vxax3z3vk764x-cuda12.9-cudnn-9.22.0.52-include
       > Call Stack (most recent call first):
       >   /nix/store/fsfnv7a0fbsxh6h7smx9phhp3f2nrx8j-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:941 (_CUDAToolkit_find_failure_message)
       >   CMakeLists.txt:39 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/0x9zpfqd7ili9n4fhskx99cdicap5zbs-cuda12.9-cudnn-frontend-1.25.0.drv
error: Cannot build '/nix/store/cmbxr788n8dkz8m9jixjp30jf76kkkd2-onnxruntime-1.27.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/94i0r0qg5i5y82md9avrmiisks1azadm-onnxruntime-1.27.1
         /nix/store/jgfz7dif4yaakfrpih5n72ml661ix860-onnxruntime-1.27.1-debug
         /nix/store/n1cgq0cxsgdldy0dl2brpa73064dy7kd-onnxruntime-1.27.1-dev
         /nix/store/rd5n36c83i8m1wfkw0b7h4m9vr61qbxx-onnxruntime-1.27.1-dist
error: Cannot build '/nix/store/hxy6z5z7rspzl1db6lbaynidyaj6c3j4-python3.14-onnxruntime-1.27.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/18b0ck7r2sg57kng9xf3q03y3rz8vf3y-python3.14-onnxruntime-1.27.1
         /nix/store/jc181pqzifi24xlxc08yqj7grs4rb1h1-python3.14-onnxruntime-1.27.1-dist
error: Cannot build '/nix/store/3ybbr2h1drzm66lrs01nvmxbklhgsms2-immich-machine-learning-3.0.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/611q4mhb4aq7zg5hhkmcfv4mdxvhkdbb-immich-machine-learning-3.0.3
         /nix/store/fjbvsj4r6a7296vv6qbbrvs761jgi410-immich-machine-learning-3.0.3-dist
error: Cannot build '/nix/store/764chnva7qswp4wc6nk9r42dlb51j4i8-unit-immich-machine-learning.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3nzxin1n8f5hrxvlywmiimv60mfp3l2f-unit-immich-machine-learning.service
error: Cannot build '/nix/store/00gj7qh3yi3b1vr8vh89kliq4irmszdb-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vb2796lnb2b9vxlqjg4w7ybwk4waywps-system-units
error: Cannot build '/nix/store/4l95bq112ncil68vicz493pzw1f6vsdd-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pnvpm3kq8kr3pz48pwdl17jnc5vgnacl-etc
error: Cannot build '/nix/store/6ds5gcgrryan9028bs205aw5v3cqx2d5-nixos-system-kaeru-26.11.20260726.624af66.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j8jf6sji7sf50y5l5n0idcajrvala6mw-nixos-system-kaeru-26.11.20260726.624af66
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."kaeru".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@puffnfresh 
@ck3d

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547055
