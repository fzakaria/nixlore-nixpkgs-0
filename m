From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in 26.05: Serious visual corruption in multiple apps (Intel Sandy Bridge integrated GPU)
Date: Sat, 06 Jun 2026 17:27:22 +0000
Message-ID: <528561.c4639838051@nixpkgs.nixlore.dev>
In-Reply-To: <528561@nixpkgs.nixlore.dev>
References: <528561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528561#issuecomment-4639838051
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh interesting! I had assumed it was a Wayland problem, apparently not.

My own `glxinfo` output seems identical:
```
$ glxinfo -B                                           
name of display: :0
display: :0  screen: 0
direct rendering: Yes
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: Intel (0x8086)
    Device: Mesa Intel(R) HD Graphics 3000 (SNB GT2) (0x126)
    Version: 26.1.1
    Accelerated: yes
    Video memory: 1536MB
    Unified memory: yes
    Preferred profile: core (0x1)
    Max core profile version: 3.3
    Max compat profile version: 3.3
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.0
OpenGL vendor string: Intel
OpenGL renderer string: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
OpenGL core profile version string: 3.3 (Core Profile) Mesa 26.1.1
OpenGL core profile shading language version string: 3.30
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile

OpenGL version string: 3.3 (Compatibility Profile) Mesa 26.1.1
OpenGL shading language version string: 3.30
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile

OpenGL ES profile version string: OpenGL ES 3.0 Mesa 26.1.1
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.00
```

I've also noticed the same display corruption problem popping up briefly in other apps:
- **Firefox**: When mousing over a tab, very occasionally the preview of that tab is messed up for half a second then displays correctly
- **Waybar**: I've seen the box for selecting of one workspace in my bar distorted once, then when I moused over it the box got redrawn with highlight colors and the distorsion disappeared

Edit: New one:
- **Dunst**: Got one notification that appeared distorted, but that was one out of over a hundred
