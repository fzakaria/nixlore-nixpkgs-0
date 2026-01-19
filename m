From: "Niahex" <Niahex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davinci-resolve 20.3.1 : OpenCL unusable on RDNA 4 (ROCm 7.0.2 ABI & Mesa crash)
Date: Mon, 19 Jan 2026 00:41:47 +0000
Message-ID: <481483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481483
X-GitHub-Login: Niahex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hello,

DaVinci Resolve (20.3.1) on NixOS with AMD RDNA 4 (gfx1200) rx 9060 xt hardware faces a critical dilemma that prevents hardware acceleration:

1. **ROCm (7.0.2) ABI Conflict:** It is currently impossible to load the ROCm ICD (`amdocl64.so`) inside the DaVinci FHS environment due to ABI incompatibilities. There is a glibc/libstdc++ mismatch between the host ROCm libraries and the FHS container's CentOS-based runtime. `clGetPlatformIDs` returns `-1001`. Attempts to force the path via `LD_LIBRARY_PATH` lead to immediate Segfaults in `libProResRAW.so`.
2. **Mesa RusticL Crash:** While RusticL can be successfully detected (via Bind Mount or internal packaging), it triggers a GPU driver crash (`Illegal opcode in command stream`) immediately upon initialization on this specific RDNA 4 hardware.


### Steps to reproduce

1. **Hardware:** AMD Radeon RX 9060 XT (gfx1200 / RDNA 4).
2. **NixOS Config:** `services.xserver.videoDrivers = [ "amdgpu" ]` with ROCm enabled.
3. **Attempt 1 (ROCm):** Bind mount `/etc/OpenCL` or use `rocmPackages.clr.icd`.
* **Result:** GPU not detected. `clGetPlatformIDs` returns `-1001` because the ICD fails to `dlopen` due to symbol lookup errors.


4. **Attempt 2 (RusticL):** Force `RUSTICL_ENABLE=radeonsi`.
* **Result:** DaVinci detects the GPU ("AMD Radeon Graphics (radeonsi...)").
* **Crash:** Immediate GPU reset and Ring Timeout.


### Expected behaviour

* **ROCm:** Should be usable inside the FHS environment without ABI breakage. * **Mesa:** RusticL should not emit illegal opcodes or cause ring timeouts on RDNA 4 hardware.

### Screenshots

_No response_

### Relevant log output

```console
**Kernel Log (RusticL Crash):**


kernel: amdgpu 0000:03:00.0: ring gfx_0.0.0 timeout
kernel: [drm:gfx_v12_0_bad_op_irq [amdgpu]] *ERROR* Illegal opcode in command stream
kernel: amdgpu 0000:03:00.0: [drm] device wedged, but recovered through reset



**DaVinci Log (ResolveDebug.txt):**


GPU.SingleBoardMgr | INFO | Board manager thread for "AMD Radeon Graphics (radeonsi...)" is ready.
...
amdgpu: The CS has cancelled because the context is lost. This context is guilty of a hard recovery.
```

### Additional context

Over 20 attempts were made to wrap the package with various configurations:

* **Bind Mounts:** `extraBwrapArgs = [ "--bind /run/opengl-driver/etc/OpenCL /etc/OpenCL" ]` is the only way to expose the ICD but triggers the Mesa crash.
* **Environment Variables:** `LIBGL_DRIVERS_PATH`, `OCL_ICD_VENDORS`, and `__EGL_VENDOR_LIBRARY_FILENAMES` were tested without success for ROCm.
* **Zink:** Forcing OpenGL over Vulkan via Zink also results in Segfaults.
* **Isolation:** The issue seems to be a fundamental conflict between the FHS requirement of DaVinci and the modern ROCm/Mesa requirements for RDNA 4.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos-unstable"`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`

### Notify maintainers

Davinci : @amarshall @XBagon 
Rocm : @LunNova 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481483
