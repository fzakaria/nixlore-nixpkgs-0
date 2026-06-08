From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty: Failed to create EGL display
Date: Mon, 08 Jun 2026 04:40:49 +0000
Message-ID: <528962.c4645534079@nixpkgs.nixlore.dev>
In-Reply-To: <528962@nixpkgs.nixlore.dev>
References: <528962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528962#issuecomment-4645534079
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes , i did read the documentation on the site but it didnt lead anywhere sadly.
And since this is nix, i cant really modify library versions or install a binary exactly , thats why i raised an issue here . It is most likelly a dependacy issue or something breaking elsewhere in nix ( gtk, nvidia etc) as i didnt modify anything for it to break other than updating my flake.

I have tried to provide even more information to help reach a conclusion .
I anything else is needed i will try to provide it ASAP.

## glxinfo -B
```
~ 
❯ glxinfo -B
name of display: :0
display: :0  screen: 0
direct rendering: Yes
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: AMD (0x1002)
    Device: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32) (0x1638)
    Version: 26.1.1
    Accelerated: yes
    Video memory: 512MB
    Unified memory: yes
    Preferred profile: core (0x1)
    Max core profile version: 4.6
    Max compat profile version: 4.6
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.2
Memory info (GL_ATI_meminfo):
    VBO free memory - total: 98 MB, largest block: 98 MB
    VBO free aux. memory - total: 3499 MB, largest block: 3499 MB
    Texture free memory - total: 98 MB, largest block: 98 MB
    Texture free aux. memory - total: 3499 MB, largest block: 3499 MB
    Renderbuffer free memory - total: 98 MB, largest block: 98 MB
    Renderbuffer free aux. memory - total: 3499 MB, largest block: 3499 MB
Memory info (GL_NVX_gpu_memory_info):
    Dedicated video memory: 512 MB
    Total available memory: 4148 MB
    Currently available dedicated video memory: 98 MB
OpenGL vendor string: AMD
OpenGL renderer string: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL core profile version string: 4.6 (Core Profile) Mesa 26.1.1
OpenGL core profile shading language version string: 4.60
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile

OpenGL version string: 4.6 (Compatibility Profile) Mesa 26.1.1
OpenGL shading language version string: 4.60
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile

OpenGL ES profile version string: OpenGL ES 3.2 Mesa 26.1.1
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
```
## eglinfo -B 

```

~ 
❯ eglinfo -B 
GBM platform:
_amdgpu_device_initialize: amdgpu_query_info(ACCEL_WORKING) failed (-13)
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.1
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.1
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.1
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Wayland platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.1
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.1
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.1
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

X11 platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.1
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.1
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.1
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Surfaceless platform:
EGL API version: 1.5
EGL vendor string: NVIDIA
EGL version string: 1.5
EGL client APIs: OpenGL_ES OpenGL
OpenGL core profile vendor: NVIDIA Corporation
OpenGL core profile renderer: NVIDIA GeForce GTX 1650/PCIe/SSE2
OpenGL core profile version: 4.6.0 NVIDIA 595.71.05
OpenGL core profile shading language version: 4.60 NVIDIA
OpenGL compatibility profile vendor: NVIDIA Corporation
OpenGL compatibility profile renderer: NVIDIA GeForce GTX 1650/PCIe/SSE2
OpenGL compatibility profile version: 4.6.0 NVIDIA 595.71.05
OpenGL compatibility profile shading language version: 4.60 NVIDIA
OpenGL ES profile vendor: NVIDIA Corporation
OpenGL ES profile renderer: NVIDIA GeForce GTX 1650/PCIe/SSE2
OpenGL ES profile version: OpenGL ES 3.2 NVIDIA 595.71.05
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Device platform:
Device #0:

Platform Device platform:
EGL API version: 1.5
EGL vendor string: NVIDIA
EGL version string: 1.5
EGL client APIs: OpenGL_ES OpenGL
OpenGL core profile vendor: NVIDIA Corporation
OpenGL core profile renderer: NVIDIA GeForce GTX 1650/PCIe/SSE2
OpenGL core profile version: 4.6.0 NVIDIA 595.71.05
OpenGL core profile shading language version: 4.60 NVIDIA
OpenGL compatibility profile vendor: NVIDIA Corporation
OpenGL compatibility profile renderer: NVIDIA GeForce GTX 1650/PCIe/SSE2
OpenGL compatibility profile version: 4.6.0 NVIDIA 595.71.05
OpenGL compatibility profile shading language version: 4.60 NVIDIA
OpenGL ES profile vendor: NVIDIA Corporation
OpenGL ES profile renderer: NVIDIA GeForce GTX 1650/PCIe/SSE2
OpenGL ES profile version: OpenGL ES 3.2 NVIDIA 595.71.05
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Device #1:

Platform Device platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.1
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.1
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.64, 6.18.32)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.1
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Device #2:

Platform Device platform:
libEGL warning: pci id for fd 25: 10de:1f9d, driver (null)

pci id for fd 27: 10de:1f9d, driver (null)
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: Mesa
OpenGL core profile renderer: zink Vulkan 1.4(NVIDIA GeForce GTX 1650 (NVIDIA_PROPRIETARY))
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.1
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: Mesa
OpenGL compatibility profile renderer: zink Vulkan 1.4(NVIDIA GeForce GTX 1650 (NVIDIA_PROPRIETARY))
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.1
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: Mesa
OpenGL ES profile renderer: zink Vulkan 1.4(NVIDIA GeForce GTX 1650 (NVIDIA_PROPRIETARY))
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.1
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Device #3:

Platform Device platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: Mesa
OpenGL core profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.1
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: Mesa
OpenGL compatibility profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.1
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: Mesa
OpenGL ES profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.1
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

```
## lsmod | grep -E 'amdgpu|nvidia'

```
~ 
❮ lsmod | grep -E 'amdgpu|nvidia'
amdgpu              16007168  22
nvidia_drm            147456  5
nvidia_modeset       1818624  1 nvidia_drm
nvidia_uvm           2375680  0
amdxcp                 12288  1 amdgpu
drm_panel_backlight_quirks    12288  1 amdgpu
gpu_sched              69632  1 amdgpu
drm_buddy              32768  1 amdgpu
drm_exec               16384  1 amdgpu
drm_suballoc_helper    16384  1 amdgpu
drm_display_helper    319488  1 amdgpu
cec                    77824  2 drm_display_helper,amdgpu
i2c_algo_bit           24576  1 amdgpu
drm_ttm_helper         20480  3 amdgpu,nvidia_drm
ttm                   126976  2 amdgpu,drm_ttm_helper
video                  81920  2 amdgpu,nvidia_modeset
crc16                  12288  3 bluetooth,amdgpu,ext4
nvidia              105807872  13 nvidia_uvm,nvidia_drm,nvidia_modeset

```
