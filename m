From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty: Failed to create EGL display
Date: Wed, 10 Jun 2026 15:15:44 +0000
Message-ID: <528962.c4671720716@nixpkgs.nixlore.dev>
In-Reply-To: <528962@nixpkgs.nixlore.dev>
References: <528962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528962#issuecomment-4671720716
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on an AMD strix halo system. Just providing the same information as  @LamprosPitsillos in case it's useful (I think it's mostly the same as what they posted). `ghostty` worked fine before changing to 26.05 (ghostty came from nixos-unstable in both cases):
```
❯ ghostty
info: ghostty version=1.2.2
info: ghostty build optimize=ReleaseFast
info: runtime=apprt.Runtime.gtk
info: font_backend=font.main.Backend.fontconfig_freetype
info: dependency harfbuzz=12.1.0
info: dependency fontconfig=21701
info: renderer=renderer.generic.Renderer(renderer.OpenGL)
info: libxev default backend=io_uring
info(os_locale): setlocale from env result=en_DK.UTF-8
info(gtk): GTK version build=4.18.6 runtime=4.18.6
info(gtk): libadwaita version build=1.7.6 runtime=1.7.6
info: reading configuration file path=/home/adtu/.config/ghostty/config
info(config): default shell src=passwd value=/run/current-system/sw/bin/fish
info(config): default working directory src=passwd value=/home/adtu
warning(gtk_ghostty_application): setting GDK_DEBUG=
warning(gtk_ghostty_application): setting GDK_DISABLE=gles-api,vulkan
info(gtk_systemd_cgroup): transient scope created cgroup=/user.slice/user-1000.slice/user@1000.service/app.slice/app-ghostty-transient-37786.scope
info(gtk_ghostty_application): cgroup isolation enabled base=/user.slice/user-1000.slice/user@1000.service/app.slice/app-ghostty-transient-37786.scope
warning(gtk_ghostty_surface): failed to make GL context current: Failed to create EGL display
warning(gtk_ghostty_surface): this error is almost always due to a library, driver, or GTK issue
warning(gtk_ghostty_surface): this is a common cause of this issue: https://ghostty.org/docs/help/gtk-opengl-context
```

```
# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.05 (Yarara), 26.05.20260608.bd0ff2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p2hwi96xf5iwc719jspcn1c0dh3sn7rp-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source`
```


```
❯ glxinfo -B
name of display: :0
display: :0  screen: 0
direct rendering: Yes
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: AMD (0x1002)
    Device: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11) (0x1586)
    Version: 26.1.2
    Accelerated: yes
    Video memory: 512MB
    Unified memory: yes
    Preferred profile: core (0x1)
    Max core profile version: 4.6
    Max compat profile version: 4.6
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.2
Memory info (GL_ATI_meminfo):
    VBO free memory - total: 49 MB, largest block: 49 MB
    VBO free aux. memory - total: 61483 MB, largest block: 61483 MB
    Texture free memory - total: 49 MB, largest block: 49 MB
    Texture free aux. memory - total: 61483 MB, largest block: 61483 MB
    Renderbuffer free memory - total: 49 MB, largest block: 49 MB
    Renderbuffer free aux. memory - total: 61483 MB, largest block: 61483 MB
Memory info (GL_NVX_gpu_memory_info):
    Dedicated video memory: 512 MB
    Total available memory: 64548 MB
    Currently available dedicated video memory: 49 MB
OpenGL vendor string: AMD
OpenGL renderer string: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL core profile version string: 4.6 (Core Profile) Mesa 26.1.2
OpenGL core profile shading language version string: 4.60
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile

OpenGL version string: 4.6 (Compatibility Profile) Mesa 26.1.2
OpenGL shading language version string: 4.60
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile

OpenGL ES profile version string: OpenGL ES 3.2 Mesa 26.1.2
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
```


```
❯ eglinfo -B
GBM platform:
_amdgpu_device_initialize: amdgpu_query_info(ACCEL_WORKING) failed (-13)
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.2
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.2
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.2
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Wayland platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.2
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.2
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.2
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

X11 platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.2
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.2
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.2
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Surfaceless platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.2
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.2
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.2
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Device platform:
Device #0:

Platform Device platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.2
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.2
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon 8060S Graphics (radeonsi, strix_halo, ACO, DRM 3.64, 7.0.11)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.2
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Device #1:

Platform Device platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: Mesa
OpenGL core profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.2
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: Mesa
OpenGL compatibility profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.2
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: Mesa
OpenGL ES profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.2
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20
```


```
# lsmod | grep amdgpu
amdgpu              17059840  48 amd_isp4_capture
amdxcp                 12288  1 amdgpu
drm_panel_backlight_quirks    12288  1 amdgpu
drm_buddy              32768  1 amdgpu
drm_exec               16384  1 amdgpu
drm_suballoc_helper    16384  1 amdgpu
drm_ttm_helper         20480  2 amdgpu
ttm                   126976  2 amdgpu,drm_ttm_helper
drm_display_helper    327680  1 amdgpu
cec                    77824  2 drm_display_helper,amdgpu
i2c_algo_bit           24576  1 amdgpu
crc16                  12288  2 bluetooth,amdgpu
gpu_sched              69632  2 amdxdna,amdgpu
video                  81920  1 amdgpu
```
