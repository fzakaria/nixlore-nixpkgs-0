From: "exynvii" <exynvii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender: crashes when using GPU rendering with HIP
Date: Thu, 11 Jun 2026 11:23:41 +0000
Message-ID: <530702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530702
X-GitHub-Login: exynvii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using blender with hip enabled cycles blender throws a segfault

Fixed by setting the LD_PRELOAD variable to the libamd_comgr.so.3 in /nix/store

GPU: RX 6600

### Steps to reproduce

Install blender with pkgsRocm.blender
enable HIP in Edit -> Preferences -> System -> HIP
Switch to Cycles renderer with GPU device

### Expected behaviour

Blender would switch to GPU device and use it for rendering

### Screenshots

_No response_

### Relevant log output

```console
Blender creates a file /tmp/blender.crash.txt:

# Blender 5.1.1, Unknown revision
bpy.context.space_data.shading.type = 'RENDERED'  # Property
bpy.context.space_data.context = 'RENDER'  # Property
bpy.context.scene.render.engine = 'CYCLES'  # Property
bpy.context.scene.cycles.device = 'GPU'  # Property

# backtrace
/run/current-system/sw/bin/blender(+0x1141923) [0x581f849af923]
/run/current-system/sw/bin/blender(+0x71291b) [0x581f83f8091b]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(+0x42790) [0x7bfb42e42790]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(syscall+0x1d) [0x7bfb42f2320d]
/nix/store/5qlw1kq7m8vh21sym3kfpp666qdm0hyz-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0(+0x2d56da3) [0x7bfa58556da3]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(+0x42790) [0x7bfb42e42790]
/nix/store/f87ix0mn0xlc0r4i2j136srb4s3zm11g-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm15AnalysisManagerINS_8FunctionEJEE13getResultImplEPNS_11AnalysisKeyERS1_+0x4c5) [0x7bfb2f6223c5]
/nix/store/f87ix0mn0xlc0r4i2j136srb4s3zm11g-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm15AnalysisManagerINS_8FunctionEJEE13getResultImplEPNS_11AnalysisKeyERS1_+0x1f3) [0x7bfb2f6220f3]
/nix/store/f87ix0mn0xlc0r4i2j136srb4s3zm11g-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm15InstCombinePass3runERNS_8FunctionERNS_15AnalysisManagerIS1_JEEE+0x40) [0x7bfb3096cf80]
/nix/store/b81xb8273i0rc5zsjr7xha22q8fx199j-clang-19.1.7-lib/lib/libclang-cpp.so.19.1(+0x2358682) [0x7bfb39d58682]
/nix/store/5qlw1kq7m8vh21sym3kfpp666qdm0hyz-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0(_ZN4llvm11PassManagerINS_8FunctionENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x139) [0x7bfa5871f9e9]
/nix/store/5qlw1kq7m8vh21sym3kfpp666qdm0hyz-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0(_ZN4llvm27ModuleToFunctionPassAdaptor3runERNS_6ModuleERNS_15AnalysisManagerIS1_JEEE+0x133) [0x7bfa58724973]
/nix/store/5qlw1kq7m8vh21sym3kfpp666qdm0hyz-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0(_ZN4llvm11PassManagerINS_6ModuleENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x139) [0x7bfa5871e849]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0x1ae22dd) [0x7bfa5d4e22dd]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0x1ad947e) [0x7bfa5d4d947e]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0x17de181) [0x7bfa5d1de181]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0x2144ba9) [0x7bfa5db44ba9]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0x162f261) [0x7bfa5d02f261]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0x1440504) [0x7bfa5ce40504]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0x17bb012) [0x7bfa5d1bb012]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0xf5901e) [0x7bfa5c95901e]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0xf546ed) [0x7bfa5c9546ed]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0xf57c2f) [0x7bfa5c957c2f]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0xf5d7da) [0x7bfa5c95d7da]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(+0xf5dc66) [0x7bfa5c95dc66]
/nix/store/lxkz98v3fz3nzdp29895sfrhypss1rn6-rocm-comgr-22.0.0-rocm/lib/libamd_comgr.so.3(amd_comgr_do_action+0xd01) [0x7bfa5c971fd1]
/opt/rocm/hip/lib/libamdhip64.so(+0x439e6f) [0x7bfa5f439e6f]
/opt/rocm/hip/lib/libamdhip64.so(+0x43bc11) [0x7bfa5f43bc11]
/opt/rocm/hip/lib/libamdhip64.so(+0x442c3f) [0x7bfa5f442c3f]
/opt/rocm/hip/lib/libamdhip64.so(+0x489f4f) [0x7bfa5f489f4f]
/opt/rocm/hip/lib/libamdhip64.so(+0x4342dc) [0x7bfa5f4342dc]
/opt/rocm/hip/lib/libamdhip64.so(+0x4947b6) [0x7bfa5f4947b6]
/opt/rocm/hip/lib/libamdhip64.so(+0x4b7948) [0x7bfa5f4b7948]
/opt/rocm/hip/lib/libamdhip64.so(+0x4a9c9d) [0x7bfa5f4a9c9d]
/opt/rocm/hip/lib/libamdhip64.so(+0x494d2e) [0x7bfa5f494d2e]
/opt/rocm/hip/lib/libamdhip64.so(+0x47d6d7) [0x7bfa5f47d6d7]
/opt/rocm/hip/lib/libamdhip64.so(+0x3937b8) [0x7bfa5f3937b8]
/opt/rocm/hip/lib/libamdhip64.so(+0x3942c4) [0x7bfa5f3942c4]
/opt/rocm/hip/lib/libamdhip64.so(+0x394a56) [0x7bfa5f394a56]
/run/current-system/sw/bin/blender(+0x44b408d) [0x581f87d2208d]
/run/current-system/sw/bin/blender(+0x44aa8eb) [0x581f87d188eb]
/run/current-system/sw/bin/blender(+0x493a75b) [0x581f881a875b]
/run/current-system/sw/bin/blender(+0x4933195) [0x581f881a1195]
/run/current-system/sw/bin/blender(+0x491fb11) [0x581f8818db11]
/run/current-system/sw/bin/blender(+0x4922beb) [0x581f88190beb]
/run/current-system/sw/bin/blender(+0x467baf2) [0x581f87ee9af2]
/run/current-system/sw/bin/blender(+0x307bccc) [0x581f868e9ccc]
/run/current-system/sw/bin/blender(+0x307f319) [0x581f868ed319]
/run/current-system/sw/bin/blender(+0x3077917) [0x581f868e5917]
/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/libpython3.13.so.1.0(+0x18e5f1) [0x7bfb43f8e5f1]
/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1a2) [0x7bfb43f87ac2]
/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x9975) [0x7bfb441e2fc5]
/run/current-system/sw/bin/blender(+0x2308685) [0x581f85b76685]
/run/current-system/sw/bin/blender(+0x20dc8e3) [0x581f8594a8e3]
/run/current-system/sw/bin/blender(+0x2c8f566) [0x581f864fd566]
/run/current-system/sw/bin/blender(+0x2c8f640) [0x581f864fd640]
/run/current-system/sw/bin/blender(+0x1204f7a) [0x581f84a72f7a]
/run/current-system/sw/bin/blender(+0x9df135) [0x581f8424d135]
/run/current-system/sw/bin/blender(+0x15931a3) [0x581f84e011a3]
/run/current-system/sw/bin/blender(+0x159338f) [0x581f84e0138f]
/run/current-system/sw/bin/blender(+0x15a0380) [0x581f84e0e380]
/run/current-system/sw/bin/blender(+0x158db18) [0x581f84dfbb18]
/run/current-system/sw/bin/blender(+0x6e9cdd) [0x581f83f57cdd]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(+0x2b285) [0x7bfb42e2b285]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(__libc_start_main+0x88) [0x7bfb42e2b338]
/run/current-system/sw/bin/blender(+0x70d1f5) [0x581f83f7b1f5]

# Python backtrace
```

### Additional context

happens on both stable and unstable nixos

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.11 (Zokor), 26.11pre1011622.a799d3e3886d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/86qajb7wx25jji6mcmm7h26s7lsn0frl-nixos/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530702
