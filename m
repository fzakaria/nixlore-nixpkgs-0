From: "inarlett" <inarlett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.torch:MES failed to respond to msg=REMOVE_QUEUE
Date: Fri, 02 Jan 2026 14:48:46 +0000
Message-ID: <476250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476250
X-GitHub-Login: inarlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

For reference, please see the information provided in this link.
[https://discourse.nixos.org/t/amd-apu-graphics-driver-resets-periodically-on-wayland-after-upgrading-to-25-11/72982](url)
and following issues
#466945
However, the bug I encountered is a variant of this one. (with MES failed to respond to msg=REMOVE_QUEUE) 
and i can use ollama which enabled rocmsupport without issue) 
----
running any training python script with pytorch(use device=cuda(rocm support for torch) rather than cpu which works fine):
python train_gpu.py
output:

[training.log](https://github.com/user-attachments/files/24408423/training.log)# ocr result,can't process with WM because it will be crashed and back on DM(sddm)

### Steps to reproduce

CPU: AMD Ryzen 7 8845HS (16) @ 3.80 
GPU: AMD Radeon 780M Graphics [Integrated]
- use params
export PYTORCH_ROCM_ARCH="gfx1103" # rocminfo indicates amdgcn-amd-amdhsa--gfx1103
export HSA_OVERRIDE_GFX_VERSION=11.0.3 # using 11.0.0 doesn't work either.

- MES
sudo cat /sys/module/amdgpu/parameters/mes  
0

- use high resource to run training(likely batch_size = 64)
- Furthermore, please visit my nix configuration, I have updated it. In [https://github.com/inarlett/nixos_conf](https://github.com/inarlett/nixos_conf) main branch

### Expected behaviour

Running training without crashes WM(i3 or hyprland)

### Screenshots

_No response_

### Relevant log output
journalctl -b -1 -k
// partial information of amdgpu
Jan 02 21:40:29 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: MES failed to respond to msg=REMOVE_QUEUE
Jan 02 21:40:29 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: failed to remove hardware queue from MES, doorbell=0x1002
Jan 02 21:40:29 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: MES might be in unrecoverable state, issue a GPU reset
Jan 02 21:40:29 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: Failed to evict queue 1
Jan 02 21:40:29 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: GPU reset begin!
Jan 02 21:40:29 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: Failed to evict process queues
Jan 02 21:40:29 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: Dumping IP State
Jan 02 21:40:29 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: Dumping IP State Completed
Jan 02 21:40:31 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: MES failed to respond to msg=REMOVE_QUEUE
Jan 02 21:40:31 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: failed to unmap legacy queue
Jan 02 21:40:33 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: MES failed to respond to msg=REMOVE_QUEUE
Jan 02 21:40:33 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: failed to unmap legacy queue
Jan 02 21:40:33 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: MODE2 reset
Jan 02 21:40:33 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: GPU reset succeeded, trying to resume
Jan 02 21:40:33 inf-desktop kernel: [drm] PCIE GART of 512M enabled (table at 0x000000817FD00000).
Jan 02 21:40:33 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: [drm] AMDGPU device coredump file has been created
Jan 02 21:40:33 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: [drm] Check your /sys/class/drm/card1/device/devcoredump/data
Jan 02 21:40:33 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: SMU is resuming...
Jan 02 21:40:33 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: SMU is resumed successfully!
Jan 02 21:40:33 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: [drm] DMUB hardware initialized: 
version=0x08005400
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 6 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 7 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 8 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 9 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 10 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 11 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring sdma0 uses VM inv eng 12 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring vcn_unified_0 uses VM inv eng 0 on hub 8
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring jpeg_dec uses VM inv eng 1 on hub 8
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: ring mes_kiq_3.1.0 uses VM inv eng 13 on hub 0
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: amdgpu: GPU reset(2) succeeded!
Jan 02 21:40:34 inf-desktop kernel: amdgpu 0000:63:00.0: [drm] device wedged, but recovered through reset
Jan 02 21:40:34 inf-desktop kernel: amdgpu: Freeing queue vital buffer 0x7f50ec800000, queue evicted
Jan 02 21:40:34 inf-desktop kernel: amdgpu: Freeing queue vital buffer 0x7f50ece00000, queue evicted

```console

```

### Additional context

_No response_

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/4r1chb5ip4hcmzqsgadr26bx96wsz909-nix-info
copying path '/nix/store/4r1chb5ip4hcmzqsgadr26bx96wsz909-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251124.5ae3b07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/bj0w1p6i3mnkgm1akrb4ihfidpz5jyrk-nixpkgs/nixpkgs`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476250
