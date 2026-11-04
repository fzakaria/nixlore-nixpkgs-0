From: "tanyesil" <tanyesil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.nvidiaPackages: kernel NULL pointer dereference in nv_drm_framebuffer_init (isVidmem) on Wayland HDMI hotplug
Date: Wed, 04 Nov 2026 20:06:23 +0000
Message-ID: <583307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583307
X-GitHub-Login: tanyesil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Unstable (26.11, commit `1d060086d60cb76a40cf37109f979d88a5bd6396`)

### Describe the bug

In NVIDIA driver branches `580.x`, `595.x` (`production` `595.112.07`), and `615.x` (`new_feature` `615.78.08`), `nv_drm_framebuffer_init()` in `nvidia-drm/nvidia-drm-fb.c` unconditionally calls `nvKms->isVidmem(nv_gem->pMemory)` on GEM objects without checking if `nv_gem->pMemory` is `NULL`:

```c
if (!nvKms->isVidmem(nv_gem->pMemory) && nv_dev->hasVideoMemory) {
    non_scanout_mem_backed = true;
}
```

Inside `src/nvidia-modeset/kapi/src/nvkms-kapi.c`, `IsVidmem()` unconditionally dereferences `memory->isVidmem`:

```c
static NvBool IsVidmem(const struct NvKmsKapiMemory *memory)
{
    return memory->isVidmem;
}
```

However, several `nvidia-drm` GEM object types legitimately have `nv_gem->pMemory == NULL`:
1. `nv_drm_gem_user_memory` (`DRM_IOCTL_NVIDIA_GEM_IMPORT_USERSPACE_MEMORY`), allocated by `libnvidia-allocator.so` (`nvidia-drm_gbm.so`) when creating `GBM_BO_USE_LINEAR` buffers.
2. `nv_drm_gem_dma_buf` (`nv_drm_gem_prime_import_sg_table`), when a cross-GPU PRIME DMA-BUF is imported on non-Tegra discrete GPUs (where `nvKms->getSystemMemoryHandleFromDmaBuf()` returns `NULL`).

On hybrid Optimus setups running Wayland (e.g., KDE Plasma 6 `kwin_wayland` rendering on an Intel `i915` iGPU with external `HDMI`/`DP` ports wired to the NVIDIA dGPU), hotplugging an external monitor causes KWin's `EglGbmLayerSurface::createSurface()` to test `MultiGpuImportMode::GpuCopy` with `DRM_FORMAT_MOD_LINEAR` on the NVIDIA hardware cursor plane before falling back to `MultiGpuImportMode::DumbBuffer`. That allocates a linear GBM BO with `nv_gem->pMemory == NULL` and passes it to `DRM_IOCTL_MODE_ADDFB2`, triggering an immediate kernel NULL pointer dereference panic and halting the system.

References:
- Upstream NVIDIA issue: https://github.com/NVIDIA/open-gpu-kernel-modules/discussions/1356
- Fedora RPM Fusion patch: https://github.com/rpmfusion/nvidia-580xx-kmod/blob/master/fix-hardware-cursor-crash.patch
  - The RPM Fusion patch removes the `non_scanout_mem_backed` flag and the unguarded `nvKms->isVidmem(nv_gem->pMemory)` check from `nv_drm_framebuffer_init()`, so `nv_drm_framebuffer_init()` always calls `nvKms->createSurface()`. Inside `nvkms-kapi.c`, `CreateSurface()` -> `GetSurfaceParams()` already checks `if (memory == NULL) return FALSE;`, causing `createSurface()` to return `NULL` and `nv_drm_framebuffer_init()` to cleanly fail with `-EINVAL` (allowing KWin to fall back to `MultiGpuImportMode::DumbBuffer` instead of crashing the kernel or creating a dummy `nv_fb->pSurface = NULL` framebuffer that later fails atomic commit).

### Hardware & System Details

- **Model:** OMEN by HP Laptop 17-ck2xxx (Board `8BAD`, `x86_64-linux`)
- **CPU:** 13th Gen Intel Core i9-13900HX
- **iGPU (`card1`):** `00:02.0` Intel Corporation Raptor Lake-S UHD Graphics `[8086:a788]` (rev 04) (`i915`, driving internal panel `eDP-1`)
- **dGPU (`card0`):** `01:00.0` NVIDIA Corporation AD104M [GeForce RTX 4080 Max-Q / Mobile] `[10de:27e0]` (rev a1) (`nvidia-drm` `595.112.07`, wired directly to external `HDMI-A-1`, `DP-1`, `DP-2`, `DP-3`, and MUX `eDP-2`)
- **Kernel:** Linux `7.3.1` (`pkgs.linuxPackages_latest`)
- **Desktop Environment / Compositor:** KDE Plasma `6.8.2` (`kwin_wayland` via `plasma-login-manager`)

### Steps to reproduce

1. Configure a hybrid Optimus laptop (Intel `i915` driving internal `eDP-1`, NVIDIA dGPU driving external `HDMI-A-1`) with `services.xserver.videoDrivers = [ "nvidia" ];`, `hardware.nvidia.modesetting.enable = true;`, and KDE Plasma 6 Wayland (`kwin_wayland`).
2. Boot into the Plasma Wayland session and connect an external HDMI display.
3. The kernel immediately panics with a NULL pointer dereference in `nvidia_modeset` (`IsVidmem`) via `nv_drm_framebuffer_create` (`DRM_IOCTL_MODE_ADDFB2`).

### Expected behavior

Connecting an external HDMI display does not panic the kernel and the external display outputs normally.

### Notify maintainers

@kiskae @edwtjo

---
Created by: Gemini 4 Argon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583307
