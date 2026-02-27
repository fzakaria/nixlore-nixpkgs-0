From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottles: does not detect discrete gpu
Date: Fri, 27 Feb 2026 13:01:20 +0000
Message-ID: <494812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494812
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

For more than a year, bottles (from nixpkgs) does not seem to detect the discete gpu on my laptop.
I tried lauching it with `DRI_PRIME =1`, adding this as a per-bottle viariable, adding other weird env variables, etc.

Bottles from flatpak immediately found my discrete gpu.

### Steps to reproduce

1. Install bottles from nixpkgs
2. Launch bottles
3. Go to top right right burger menu-> About Bottles-> Troubleshooting-> Debugging Information
4. Notice it only lists intel as a vendor, which is my intergrated graphics gpu

### Expected behaviour

In step 4. it should detect amd as a separate vendor.

### Screenshots

_No response_

### Relevant log output

```console
Nixos bottles Debugging Information:

Official Package: false
Version: '61.1'
DE/WM: plasma
Display:
    X.org: true
    X.org (port): :0
    Wayland: true
Graphics:
    vendors:
        intel:
            vendor: intel
            envs:
                DRI_PRIME: '1'
            icd: /run/opengl-driver/share/vulkan/icd.d/intel_hasvk_icd.x86_64.json:/run/opengl-driver/share/vulkan/icd.d/intel_icd.x86_64.json:/run/opengl-driver-32/share/vulkan/icd.d/intel_hasvk_icd.i686.json:/run/opengl-driver-32/share/vulkan/icd.d/intel_icd.i686.json
    prime:
        integrated: null
        discrete: null
Kernel:
    Type: Linux
    Version: 6.18.10
Disk:
    Total: 12548648960
    Free: 12548648960
RAM:
    MemTotal: 23.4GiB
    MemAvailable: 16.7GiB
Bottles_envs: null


Flatpak bottles Debugging Information:

Official Package: true
Version: '62.0'
DE/WM: plasma
Display:
    X.org: true
    X.org (port): :0
    Wayland: true
Graphics:
    vendors:
        amd: &amp;id002
            vendor: amd
            envs:
                DRI_PRIME: '1'
            icd: /usr/share/vulkan/icd.d/radeon_icd.x86_64.json:/usr/lib/x86_64-linux-gnu/GL/vulkan/icd.d/radeon_icd.x86_64.json:/usr/lib/i386-linux-gnu/GL/vulkan/icd.d/radeon_icd.i686.json
        intel: &amp;id001
            vendor: intel
            envs:
                DRI_PRIME: '1'
            icd: /usr/share/vulkan/icd.d/intel_icd.x86_64.json:/usr/share/vulkan/icd.d/intel_hasvk_icd.x86_64.json:/usr/lib/x86_64-linux-gnu/GL/vulkan/icd.d/intel_icd.x86_64.json:/usr/lib/x86_64-linux-gnu/GL/vulkan/icd.d/intel_hasvk_icd.x86_64.json:/usr/lib/i386-linux-gnu/GL/vulkan/icd.d/intel_icd.i686.json:/usr/lib/i386-linux-gnu/GL/vulkan/icd.d/intel_hasvk_icd.i686.json
    prime:
        integrated: *id001
        discrete: *id002
Kernel:
    Type: Linux
    Version: 6.18.10
Disk:
    Total: 12548648960
    Free: 12548476928
RAM:
    MemTotal: 23.4GiB
    MemAvailable: 16.5GiB
Bottles_envs: null


Fastfetch output:

OS: NixOS 26.05 (Yarara) x86_64
Host: Inspiron 5567
Kernel: Linux 6.18.10
Uptime: 2 hours, 46 mins
Packages: 2731 (nix-system), 28 (nix-user), 22 (flatpak)
Shell: bash 5.3.9
Display (LGD0525): 1366x768 in 16", 60 Hz [Built-in]
DE: KDE Plasma 6.5.5
WM: KWin (Wayland)
WM Theme: Breeze
Theme: Breeze (Dark) [Qt]
Icons: breeze-dark [Qt], breeze-dark [GTK2/3/4]
Font: Noto Sans (10pt) [Qt], Noto Sans (10pt) [GTK2/3/4]
Cursor: breeze (24px)
Terminal: konsole 25.12.2
CPU: Intel(R) Core(TM) i5-7200U (4) @ 3.10 GHz
GPU 1: AMD Radeon R5 M445 Series [Discrete]
GPU 2: Intel HD Graphics 620 @ 1.00 GHz [Integrated]
Memory: 6.89 GiB / 23.37 GiB (29%)
Swap: Disabled
Disk (/): 110.19 GiB / 195.85 GiB (56%) - ext4
Disk (/home): 616.18 GiB / 716.87 GiB (86%) - ext4
Local IP (wlp2s0): 192.168.2.13/24
Battery (DELL 35RH35C): 54% [AC Connected]
Locale: en_US.UTF-8
```

### Additional context

I've also tested that my dgpu isn't used by nixos bottles with nvtop.

Other stuff that I've seen being asked to run by various people:
```console
$ vulkaninfo | grep "GPU[0123]" -A 10
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -9 from call to vkCreateInstance in ICD /nix/store/ikgcxdw09g63rxb40w73m36474rds29c-mesa-26.0.0/lib/libvulkan_dzn.so. Skipping this driver.
GPU0:
VkPhysicalDeviceProperties:
---------------------------
        apiVersion        = 1.4.335 (4211023)
        driverVersion     = 26.0.0 (109051904)
        vendorID          = 0x8086
        deviceID          = 0x5916
        deviceType        = PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU
        deviceName        = Intel(R) HD Graphics 620 (KBL GT2)
        pipelineCacheUUID = 461590ec-bfa9-92a8-ac89-395bdb36b4f9

--
GPU1:
VkPhysicalDeviceProperties:
---------------------------
        apiVersion        = 1.4.335 (4211023)
        driverVersion     = 26.0.0 (109051904)
        vendorID          = 0x1002
        deviceID          = 0x6900
        deviceType        = PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
        deviceName        = AMD Radeon R5 M445 Series (RADV ICELAND)
        pipelineCacheUUID = 6181f960-4656-ae9a-ee48-71b530c6d043

--
GPU2:
VkPhysicalDeviceProperties:
---------------------------
        apiVersion        = 1.4.335 (4211023)
        driverVersion     = 26.0.0 (109051904)
        vendorID          = 0x10005
        deviceID          = 0x0000
        deviceType        = PHYSICAL_DEVICE_TYPE_CPU
        deviceName        = llvmpipe (LLVM 21.1.8, 256 bits)
        pipelineCacheUUID = 32362e30-2e30-6161-6161-616161616161
```

```console
$ DRI_PRIME=1 glxinfo | grep "OpenGL renderer"
OpenGL renderer string: AMD Radeon R5 M445 Series (radeonsi, iceland, ACO, DRM 3.64, 6.18.10)
```

```console
$ VK_INSTANCE_LAYERS=VK_LAYER_MESA_overlay VK_LAYER_MESA_OVERLAY_CONFIG=help vkcube
Selected WSI platform: wayland
Layer params using VK_LAYER_MESA_OVERLAY_CONFIG=
        device=0|1
        format=0|1
        fps=0|1
        frame=0|1
        frame_timing=0|1
        submit=0|1
        draw=0|1
        draw_indexed=0|1
        draw_indirect=0|1
        draw_indexed_indirect=0|1
        draw_indirect_count=0|1
        draw_indexed_indirect_count=0|1
        dispatch=0|1
        dispatch_indirect=0|1
        pipeline_graphics=0|1
        pipeline_compute=0|1
        pipeline_raytracing=0|1
        acquire=0|1
        acquire_timing=0|1
        present_timing=0|1
        vertices=0|1
        primitives=0|1
        vert_invocations=0|1
        geom_invocations=0|1
        geom_primitives=0|1
        clip_invocations=0|1
        clip_primitives=0|1
        frag_invocations=0|1
        tess_ctrl_patches=0|1
        tess_eval_invocations=0|1
        compute_invocations=0|1
        gpu_timing=0|1
        position=top-left|top-right|bottom-left|bottom-right
        fps_sampling_period=number-of-milliseconds
        no_display=0|1
        output_file=/path/to/output.txt
        width=width-in-pixels
        height=height-in-pixels
Selected GPU 1: AMD Radeon R5 M445 Series (RADV ICELAND), type: DiscreteGpu
ERROR opening output file: Bad address
ERROR opening output file: Bad address
```

Similar issues, on other places
https://github.com/bottlesdevs/Bottles/issues/2694
https://github.com/bottlesdevs/Bottles/issues/849
https://community.frame.work/t/bottles-wine-how-to-force-dgpu/58879
https://mander.xyz/post/24681046
https://discourse.nixos.org/t/how-to-use-discrete-amd-gpu-in-bottles-or-globally/59976
https://github.com/bottlesdevs/Bottles/issues/2967

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/bs/.config/nix/nix.conf:/nix/store/7qhprcbmbq7i8v26mxf2l4xrssc5m4l4-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/4jikgjvy780ivjp9jfz2zv50wwxpcg0c-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/2kc0aslx1f81wwmf05k33llnsf6qzgj4-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/bs/.config/kdedefaults/nix/nix.conf:/home/bs/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/bs/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/bs/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bs/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/azm88nn29hmfnrrmh1rv0wp32a7kvwmd-lix-2.94.0/share`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@psydvl @Gliczy @XBagon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494812
