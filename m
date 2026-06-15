From: "Funky-Punky" <Funky-Punky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in 26.05: Serious visual corruption in multiple apps (Intel Sandy Bridge integrated GPU)
Date: Mon, 15 Jun 2026 12:51:42 +0000
Message-ID: <528561.c4708103245@nixpkgs.nixlore.dev>
In-Reply-To: <528561@nixpkgs.nixlore.dev>
References: <528561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528561#issuecomment-4708103245
X-GitHub-Login: Funky-Punky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey Folks - I have the same issue, but wasn't able to fix it yet.
I updated my Laptop to 26.05 a few hours ago and i am experiencing the same glitchy VSCode issues (also tried freetube mentioned above.) Using the ```--disable-gpu``` flag also fixes the problem in both cases.

However, i am on different hardware and already run ```Mesa 6.1.2```.
My laptop has an cpu internal intel gpu and an discrete amd gpu. If i want to use external displays i have to switch over to discrete graphics in BIOS. That's also when the display issues appear.

Do you have any input for me on what i could try next?

internal graphics - no issues
```
> cat internal.txt
name of display: :0
display: :0  screen: 0
direct rendering: Yes
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: Intel (0x8086)
    Device: Mesa Intel(R) HD Graphics 530 (SKL GT2) (0x191b)
    Version: 26.1.2
    Accelerated: yes
    Video memory: 31884MB
    Unified memory: yes
    Preferred profile: core (0x1)
    Max core profile version: 4.6
    Max compat profile version: 4.6
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.2
OpenGL vendor string: Intel
OpenGL renderer string: Mesa Intel(R) HD Graphics 530 (SKL GT2)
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
discrete graphics - glitching issues
```
> cat external.txt
name of display: :0
display: :0  screen: 0
direct rendering: Yes
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: AMD (0x1002)
    Device:  (radeonsi, verde, ACO, DRM 2.51, 6.18.35) (0x6820)
    Version: 26.1.2
    Accelerated: yes
    Video memory: 2048MB
    Unified memory: no
    Preferred profile: core (0x1)
    Max core profile version: 4.5
    Max compat profile version: 4.5
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.2
Memory info (GL_ATI_meminfo):
    VBO free memory - total: 1609 MB, largest block: 1609 MB
    VBO free aux. memory - total: 2018 MB, largest block: 2018 MB
    Texture free memory - total: 1609 MB, largest block: 1609 MB
    Texture free aux. memory - total: 2018 MB, largest block: 2018 MB
    Renderbuffer free memory - total: 1609 MB, largest block: 1609 MB
    Renderbuffer free aux. memory - total: 2018 MB, largest block: 2018 MB
Memory info (GL_NVX_gpu_memory_info):
    Dedicated video memory: 2048 MB
    Total available memory: 4091 MB
    Currently available dedicated video memory: 1609 MB
OpenGL vendor string: AMD
OpenGL renderer string:  (radeonsi, verde, ACO, DRM 2.51, 6.18.35)
OpenGL core profile version string: 4.5 (Core Profile) Mesa 26.1.2
OpenGL core profile shading language version string: 4.50
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile

OpenGL version string: 4.5 (Compatibility Profile) Mesa 26.1.2
OpenGL shading language version string: 4.50
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile

OpenGL ES profile version string: OpenGL ES 3.2 Mesa 26.1.2
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
```
