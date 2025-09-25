From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris-free: Can't update games
Date: Thu, 25 Sep 2025 12:38:29 +0000
Message-ID: <446027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446027
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Lutris reports "No updates found" for Silksong even though there are updates on gog.com. This seems to be caused by a missing `vulkaninfo` command.

### Steps to reproduce

1. Install Lutris from current unstable
2. Open Lutris
3. Install Silksong from `hollow_knight_silksong_1_0_28561_85021.sh` (not the latest version)
4. Right-click the game and click "Install updates"

### Expected behaviour

Should update the game

### Relevant log output

```console
No updates found

Traceback (most recent call last):

  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/exception_backstops.py", line 79, in error_wrapper
    return handler(*args, **kwargs)

  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/util/jobs.py", line 98, in wrapper
    func(*a, **kw)
    ~~~~^^^^^^^^^^

  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/util/busy.py", line 36, in on_completion
    callback(*a, **kw)
    ~~~~~~~~^^^^^^^^^^

  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/game.py", line 387, in on_installers_ready
    raise RuntimeError(_("No updates found"))

RuntimeError: No updates found

Lutris log:
[INFO:2025-09-24 16:33:16,321:application]: Starting Lutris 0.5.19
[ERROR:2025-09-24 16:33:16,335:system]: ['vulkaninfo', '--summary'] command failed: Command '['vulkaninfo', '--summary']' returned non-zero exit status 1.
[INFO:2025-09-24 16:33:16,485:startup]: "card1" is Advanced Micro Devices, Inc. [AMD/ATI] Navi 32 [Radeon RX 7700 XT / 7800 XT] (1002:747e 148c:2426 amdgpu) Driver 25.2.3
[WARNING:2025-09-24 17:13:39,978:game]: Game still running (state: running)
[INFO:2025-09-24 17:13:39,978:game]: Stopping Hollow Knight: Silksong (linux)
[WARNING:2025-09-24 18:22:26,057:game]: Game still running (state: running)
[INFO:2025-09-24 18:22:26,057:game]: Stopping Hollow Knight: Silksong (linux)
[WARNING:2025-09-24 20:47:23,946:game]: Game still running (state: running)
[INFO:2025-09-24 20:47:23,946:game]: Stopping Hollow Knight: Silksong (linux)
[WARNING:2025-09-25 14:16:49,594:game]: Game still running (state: running)
[INFO:2025-09-25 14:16:49,600:game]: Stopping Hollow Knight: Silksong (linux)
[INFO:2025-09-25 14:25:02,056:gog]: Getting game details for 1558393671
[ERROR:2025-09-25 14:25:02,405:exception_backstops]: Error handling timeout function: No updates found
Traceback (most recent call last):
  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/exception_backstops.py", line 79, in error_wrapper
    return handler(*args, **kwargs)
  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/util/jobs.py", line 98, in wrapper
    func(*a, **kw)
    ~~~~^^^^^^^^^^
  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/util/busy.py", line 36, in on_completion
    callback(*a, **kw)
    ~~~~~~~~^^^^^^^^^^
  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/game.py", line 387, in on_installers_ready
    raise RuntimeError(_("No updates found"))
RuntimeError: No updates found
[INFO:2025-09-25 14:25:17,425:gog]: Getting game details for 1558393671
[ERROR:2025-09-25 14:25:17,494:exception_backstops]: Error handling timeout function: No updates found
Traceback (most recent call last):
  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/exception_backstops.py", line 79, in error_wrapper
    return handler(*args, **kwargs)
  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/util/jobs.py", line 98, in wrapper
    func(*a, **kw)
    ~~~~^^^^^^^^^^
  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/util/busy.py", line 36, in on_completion
    callback(*a, **kw)
    ~~~~~~~~^^^^^^^^^^
  File "/nix/store/29zvm01458b8vrpmihmz95j8p5xcf612-lutris-unwrapped-0.5.19/lib/python3.13/site-packages/lutris/game.py", line 387, in on_installers_ready
    raise RuntimeError(_("No updates found"))
RuntimeError: No updates found
```

### Additional context

[Possibly related upstream issue](https://github.com/lutris/lutris/issues/5544)

Unfortunately, I get the _same_ result after installing vulkan-tools and rebooting. Maybe Lutris doesn't have it in its path, despite both being installed as part of `environment.systemPackages`?

The same command runs fine in a terminal:

```console
❯ vulkaninfo --summary
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -3 from call to vkCreateInstance in ICD /nix/store/p7lyz5261xzfhc05mgzybnhpkpiahpw7-mesa-25.2.3/lib/libvulkan_dzn.so. Skipping this driver.
==========
VULKANINFO
==========

Vulkan Instance Version: 1.4.321


Instance Extensions: count = 24
-------------------------------
VK_EXT_acquire_drm_display             : extension revision 1
VK_EXT_acquire_xlib_display            : extension revision 1
VK_EXT_debug_report                    : extension revision 10
VK_EXT_debug_utils                     : extension revision 2
VK_EXT_direct_mode_display             : extension revision 1
VK_EXT_display_surface_counter         : extension revision 1
VK_EXT_headless_surface                : extension revision 1
VK_EXT_surface_maintenance1            : extension revision 1
VK_EXT_swapchain_colorspace            : extension revision 5
VK_KHR_device_group_creation           : extension revision 1
VK_KHR_display                         : extension revision 23
VK_KHR_external_fence_capabilities     : extension revision 1
VK_KHR_external_memory_capabilities    : extension revision 1
VK_KHR_external_semaphore_capabilities : extension revision 1
VK_KHR_get_display_properties2         : extension revision 1
VK_KHR_get_physical_device_properties2 : extension revision 2
VK_KHR_get_surface_capabilities2       : extension revision 1
VK_KHR_portability_enumeration         : extension revision 1
VK_KHR_surface                         : extension revision 25
VK_KHR_surface_protected_capabilities  : extension revision 1
VK_KHR_wayland_surface                 : extension revision 6
VK_KHR_xcb_surface                     : extension revision 6
VK_KHR_xlib_surface                    : extension revision 6
VK_LUNARG_direct_driver_loading        : extension revision 1

Instance Layers: count = 9
--------------------------
VK_LAYER_INTEL_nullhw             INTEL NULL HW                1.1.73   version 1
VK_LAYER_MESA_device_select       Linux device selection layer 1.4.303  version 1
VK_LAYER_MESA_overlay             Mesa Overlay layer           1.4.303  version 1
VK_LAYER_MESA_screenshot          Mesa Screenshot layer        1.4.303  version 1
VK_LAYER_MESA_vram_report_limit   Limit reported VRAM          1.4.303  version 1
VK_LAYER_VALVE_steam_fossilize_32 Steam Pipeline Caching Layer 1.3.207  version 1
VK_LAYER_VALVE_steam_fossilize_64 Steam Pipeline Caching Layer 1.3.207  version 1
VK_LAYER_VALVE_steam_overlay_32   Steam Overlay Layer          1.3.207  version 1
VK_LAYER_VALVE_steam_overlay_64   Steam Overlay Layer          1.3.207  version 1

Devices:
========
GPU0:
	apiVersion         = 1.4.318
	driverVersion      = 25.2.3
	vendorID           = 0x1002
	deviceID           = 0x747e
	deviceType         = PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
	deviceName         = AMD Radeon RX 7700 XT (RADV NAVI32)
	driverID           = DRIVER_ID_MESA_RADV
	driverName         = radv
	driverInfo         = Mesa 25.2.3
	conformanceVersion = 1.4.0.0
	deviceUUID         = 00000000-0300-0000-0000-000000000000
	driverUUID         = 414d442d-4d45-5341-2d44-525600000000
GPU1:
	apiVersion         = 1.4.318
	driverVersion      = 25.2.3
	vendorID           = 0x10005
	deviceID           = 0x0000
	deviceType         = PHYSICAL_DEVICE_TYPE_CPU
	deviceName         = llvmpipe (LLVM 19.1.7, 256 bits)
	driverID           = DRIVER_ID_MESA_LLVMPIPE
	driverName         = llvmpipe
	driverInfo         = Mesa 25.2.3 (LLVM 19.1.7)
	conformanceVersion = 1.3.1.1
	deviceUUID         = 6d657361-3235-2e32-2e33-000000000000
	driverUUID         = 6c6c766d-7069-7065-5555-494400000000
❯ echo $?
0
```

Also tried [this patch](https://github.com/lutris/lutris/issues/5544#issuecomment-2878724077):

```console
diff --git c/modules/temporary-workarounds.nix i/modules/temporary-workarounds.nix
index a1e2b59..96a8729 100644
--- c/modules/temporary-workarounds.nix
+++ i/modules/temporary-workarounds.nix
@@ -1,6 +1,10 @@
 {
   config.nixpkgs.overlays = [
-    (_final: _prev: {
+    (_final: prev: {
+      lutris-unwrapped = prev.lutris-unwrapped.overrideAttrs (old: {
+        # https://github.com/NixOS/nixpkgs/issues/446027
+        patches = old.patches or [ ] ++ [../patches/lutris-issue-5544.patch];
+      });
     })
   ];
 }
diff --git c/patches/lutris-issue-5544.patch i/patches/lutris-issue-5544.patch
new file mode 100644
index 0000000..35dc442
--- /dev/null
+++ i/patches/lutris-issue-5544.patch
@@ -0,0 +1,11 @@
+--- i/lutris/util/graphics/gpu.py
++++ w/lutris/util/graphics/gpu.py
+@@ -120,8 +120,6 @@ def get_gpu_info(self) -> Dict[str, str]:
+     def get_vulkaninfo(self) -> Dict[str, Dict[str, str]]:
+         """Runs vulkaninfo to find the GPU name"""
+         subprocess_env = dict(os.environ)
+-        subprocess_env["VK_DRIVER_FILES"] = self.icd_files  # Currently supported
+-        subprocess_env["VK_ICD_FILENAMES"] = self.icd_files  # Deprecated
+         vulkaninfo_output = system.read_process_output(
+             ["vulkaninfo", "--summary"], env=subprocess_env, error_result=None
+         ).split("\n")
```

That got rid of the `vulkaninfo` error message, but Lutris still can't find updates.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250919.8eaee11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/store/081zspnjiwbq85jqhx89gkk2nbyrfg3y-source`

### Notify maintainers

@Steinhagen @iedame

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446027
