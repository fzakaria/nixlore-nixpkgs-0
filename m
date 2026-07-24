From: "Suchiman" <Suchiman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openimagedenoise
Date: Fri, 24 Jul 2026 21:53:13 +0000
Message-ID: <545409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545409
X-GitHub-Login: Suchiman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

OpenImageDenoise, pulled in transitively from using blender with cuda enabled, fails to build after the unstable channel updated to e2587caef70cea85dd97d7daab492899902dbf5d

1. Be on unstable e2587caef70cea85dd97d7daab492899902dbf5d
2. `nix-build --arg config "{cudaSupport=true;allowUnfree=true;}" -A openimagedenoise`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[ 77%] Performing configure step for 'OpenImageDenoise_device_cuda'
loading initial cache file /build/source/build/devices/cuda/tmp/OpenImageDenoise_device_cuda-cache-Release.cmake
-- The CXX compiler identification is GNU 15.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/adcz0m6qq2flmshdf0zz2xwjr5zbq1gr-gcc-wrapper-15.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at /nix/store/fsfnv7a0fbsxh6h7smx9phhp3f2nrx8j-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:911 (message):
Could not find `nvcc` executable in path specified by variable
CUDAToolkit_ROOT=/nix/store/fnn12qc51zh7n4i8k4f7fsh2xwdpwqsl-cuda12.9-cuda_cudart-12.9.79/nix/store/j3cy9lngp1pjiszrdy5p7b0h5h3f2qpr-cuda12.9-cuda_cccl-12.9.27
Call Stack (most recent call first):
/nix/store/fsfnv7a0fbsxh6h7smx9phhp3f2nrx8j-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:941 (_CUDAToolkit_find_failure_message)
CMakeLists.txt:23 (find_package)


-- Configuring incomplete, errors occurred!
make[2]: *** [devices/CMakeFiles/OpenImageDenoise_device_cuda.dir/build.make:92: devices/cuda/stamp/OpenImageDenoise_device_cuda-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:381: devices/CMakeFiles/OpenImageDenoise_device_cuda.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11.20260720.2d150d0`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- nixpkgs: `/nix/store/f6bsjbx4d517wdinsiysmqb8y2vdfrqq-source`

### Notify maintainers

@LeshaInc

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
GitHub: https://github.com/NixOS/nixpkgs/issues/545409
