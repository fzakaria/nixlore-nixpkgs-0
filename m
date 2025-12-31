From: "vaelendev" <vaelendev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: AMD Radeon RX 6700 GPU timeout and Vulkan ICD discovery failure on NixOS
Date: Wed, 31 Dec 2025 13:58:30 +0000
Message-ID: <475609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475609
X-GitHub-Login: vaelendev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hello,

I’m having persistent GPU freezes with my **AMD Radeon RX 6700 (Navi22)** on **NixOS 25.11** when running a **native Linux Vulkan game (Unreal Engine)**.

### Summary

* The game **does not start at all** unless I **manually force the Vulkan ICD**
* When forced, the **first launch works**
* On the **2nd or 3rd launch**, the GPU **times out and resets**
* This results in **amdgpu ring timeouts, GPU reset, and coredumps**

### Vulkan / ICD behavior

Without forcing an ICD:

* Unreal Engine fails immediately
* Error: **`VK_ERROR_INCOMPATIBLE_DRIVER`**
* Vulkan loader does not find a compatible ICD

To launch the game, I must use:

```
VK_ICD_FILENAMES=/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json ./SCP_EOA.sh
```

With this workaround:

* First launch works correctly
* On the **second or third launch**, the GPU hard-freezes
* `dmesg` reports:

  * `amdgpu: ring gfx_0.0.0 timeout`
  * GPU reset
  * DRM coredump creation

This suggests:

* **ICD discovery / Vulkan loader issue** on NixOS
* Followed by **runtime driver instability** once the ICD is forced

### Environment

```
OS: NixOS 25.11 (Xantusia) x86_64
Kernel: Linux 6.18.2
Mesa: 25.2.6 (also tested Mesa from unstable)
Vulkan API: 1.4.328
WM: niri (Wayland)
GPU: AMD Radeon RX 6700 (Discrete)
CPU: AMD Ryzen 5 5600
RAM: 16 GB
```

### Engine / RHI details

The application is a **native Linux Unreal Engine 5.6 build**.
Both **Shader Model 5 (SM5)** and **Shader Model 6 (SM6)** are supported and tested.

Behavior is **identical on both SM5 and SM6**:

* Without forcing a Vulkan ICD → immediate failure with `VK_ERROR_INCOMPATIBLE_DRIVER`
* With forced ICD → first launch works, then GPU timeout on subsequent launches

This indicates the issue is **not related to shader model selection**, feature level, or UE RHI configuration, but occurs at the **Vulkan loader / driver level**.

Additional context:

* Wayland + XWayland + xwayland-satellite → no improvement
* Gamescope → same behavior
* `/run/opengl-driver` is read-only, so ICD paths cannot be overridden system-wide
* Native Vulkan applications rely on forced `VK_ICD_FILENAMES` to run at all

### Observations

* VRAM correctly detected (10 GB VRAM, 512 MB GTT)
* GPU resets consistently after a few runs, not on first launch
* This does **not** appear to be an application bug:

  * Same binary
  * Same settings
  * Deterministic failure pattern

### TL;DR

* **Without forced ICD** → Vulkan fails with `VK_ERROR_INCOMPATIBLE_DRIVER`
* **With forced ICD** → first run OK, then GPU timeout on 2nd/3rd launch
* Points to a **Vulkan loader / ICD handling issue on NixOS**, combined with **amdgpu/Mesa instability** on Navi22

I’m opening this ticket because the only known workaround (forcing `VK_ICD_FILENAMES`) leads to GPU instability and resets after a few launches.

### Steps to reproduce

1. Boot into NixOS 25.11 with an AMD Radeon RX 6700 (Navi22) using the default amdgpu + Mesa stack
2. Launch a native Linux Vulkan application (Unreal Engine based game) without forcing any Vulkan ICD
3. Observe that the application fails immediately with: VK_ERROR_INCOMPATIBLE_DRIVER
4. Relaunch the application while manually forcing the Vulkan ICD using:
     VK_ICD_FILENAMES=/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json ./SCP_EOA.sh
     Confirm that the application starts and runs correctly on the first launch
     Close the application normally

5. Launch the same application again (2nd or 3rd run)
6. Observe a GPU freeze / timeout, followed by:
     amdgpu: ring gfx_0.0.0 timeout 
     GPU reset
     DRM coredump creation
7. System may require force shutdown via power button to restart

### Expected behaviour

The game should launch normally without needing to manually set VK_ICD_FILENAMES. The Vulkan loader should automatically detect the correct AMD Radeon ICD. Multiple launches of the game should not cause GPU timeouts or resets. The GPU should operate stably under load, with no ring timeouts or DRM coredumps. Shader compilation and rendering should succeed consistently on both SM5 and SM6 without errors. The game should run on Wayland or XWayland sessions without requiring manual overrides or special environment variables. expected behavior

### Screenshots

https://github.com/user-attachments/assets/e8283ce3-f499-4229-984f-77fb11f8e42c
https://github.com/user-attachments/assets/11238cac-9bb0-4de5-8288-0610286f877a

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.20251229.89dbf01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/rv4z0vd7v0pkadinxd1c1xmd4b850ldr-source`

### Notify maintainers

@K900  
@vcunat 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475609
