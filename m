From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intel-npu-driver: npu-umd-test's dlopen() fails to find libze_intel_npu.so
Date: Sat, 16 May 2026 05:17:37 +0000
Message-ID: <520724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520724
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `intel-npu-driver.validation` derivation includes the `npu-umd-test` binary, used to test the driver.
After installation, I get the following error:

```
$ npu-umd-test 
Test version npu-linux-driver-dev-1.28.0.dev-0 on NixOS 26.05 (Yarara) (7.0.3)
[==========] Running 220 tests from 39 test suites.
[----------] Global test environment set-up.
/build/source/validation/umd-test/testenv.hpp:92: Failure
Expected equality of these values:
  zeInitDrivers(&drvCount, nullptr, &initDriverDesc)
    Which is: ZE_RESULT_ERROR_UNINITIALIZED (0x78000001)
  ZE_RESULT_SUCCESS
    Which is: ZE_RESULT_SUCCESS (0x0)
```

This is due to a `dlopen()` failure; fixing this for a single run:

```
$ LD_LIBRARY_PATH=/nix/store/hv4gsja9pxc5rafy5466nqhixkkyjb52-intel-npu-driver-1.28.0/lib npu-umd-test 
Test version npu-linux-driver-dev-1.28.0.dev-0 on NixOS 26.05 (Yarara) (7.0.3)
[==========] Running 220 tests from 39 test suites.
[----------] Global test environment set-up.
[----------] 3 tests from Umd
[ RUN      ] Umd.ZeDevTypeStr
[       OK ] Umd.ZeDevTypeStr (0 ms)
[ RUN      ] Umd.File
[       OK ] Umd.File (0 ms)
...
```

### Steps to reproduce

On a supported platform, install the npu driver (`hardware.cpu.intel.npu.enable = true;`).
Then try to run `nix shell nixpkgs#intel-npu-driver.validation -c npu-umd-test`.

### Expected behaviour

The "${intel-npu-driver.out}/lib}" path should be added to the binary's search path, so that the npu test can run without needing to set `LD_LIBRARY_PATH`.

### Screenshots

_No response_

### Relevant log output

```console
# snippet from an strace

openat(AT_FDCWD, "/etc/ld.so.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/lib/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/usr/lib/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/usr/local/lib/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/lib/x86_64-linux-gnu/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/usr/lib/x86_64-linux-gnu/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/lib/i386-linux-gnu/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/usr/lib/i386-linux-gnu/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/lib/aarch64-linux-gnu/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/usr/lib/aarch64-linux-gnu/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/lib64/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/usr/lib64/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/usr/local/lib64/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/var/lib/flatpak/runtime/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/snap/core/current/lib/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/snap/core/current/usr/lib/libze_intel_npu.so.1", 0x7ffdd1cbb430, 0) = -1 ENOENT (No such file or directory)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`

### Notify maintainers

@pseudocc 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520724
