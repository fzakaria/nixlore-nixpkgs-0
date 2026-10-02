From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Fri, 02 Oct 2026 04:51:28 +0000
Message-ID: <486070.c5945812355@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#issuecomment-5945812355
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was messing around with the base library today, and ran into a segfault because there are no graphics libraries in the derivation.
Entered a shell using:
```
        devShells.default = pkgs-cadquery.mkShell {
          packages = [
            (pkgs-cadquery.python3.withPackages (
              ps: with ps; [
                cadquery
              ]
            ))
          ];
        };
```
Where pkgs-cadquery is your forked branch.

Source code (test.py):
```python
#!/usr/bin/env python3

import cadquery as cq
from cadquery.vis import show

if __name__ == "__main__":
    result = cq.Workplane("front").rect(10, 10)
    show(result)
```

Error:
```
2026-10-02 14:47:10.969 (   1.080s) [    7FFFF7F83780]vtkXOpenGLRenderWindow.:284    ERR| vtkXOpenGLRenderWindow (0x55555addb4e0): Could not find a decent config

2026-10-02 14:47:10.969 (   1.080s) [    7FFFF7F83780]vtkXOpenGLRenderWindow.:540   WARN| vtkXOpenGLRenderWindow (0x55555addb4e0): Could not find a decent visual

2026-10-02 14:47:10.975 (   1.086s) [    7FFFF7F83780] vtkEGLRenderWindow.cxx:391   WARN| vtkEGLRenderWindow (0x55555ade73e0): Setting an EGL display to device index: -1 require EGL_EXT_device_base EGL_EXT_platform_device EGL_EXT_platform_base extensions
2026-10-02 14:47:10.975 (   1.086s) [    7FFFF7F83780] vtkEGLRenderWindow.cxx:396   WARN| vtkEGLRenderWindow (0x55555ade73e0): Attempting to use EGL_DEFAULT_DISPLAY...
2026-10-02 14:47:10.975 (   1.086s) [    7FFFF7F83780] vtkEGLRenderWindow.cxx:401   WARN| vtkEGLRenderWindow (0x55555ade73e0): Could not initialize a device. Exiting...
2026-10-02 14:47:10.976 (   1.086s) [    7FFFF7F83780]vtkOpenGLRenderWindow.c:920   WARN| vtkEGLRenderWindow (0x55555ade73e0): Failed to initialize OpenGL functions!
2026-10-02 14:47:10.976 (   1.086s) [    7FFFF7F83780]vtkOpenGLRenderWindow.c:939   WARN| vtkEGLRenderWindow (0x55555ade73e0): Unable to find a valid OpenGL 3.2 or later implementation. Please update your video card driver to the latest version. If you are using Mesa please make sure you have version 11.2 or later and make sure your driver in Mesa supports OpenGL 3.2 such as llvmpipe or openswr. If you are on windows and using Microsoft remote desktop note that it only supports OpenGL 3.2 with nvidia quadro cards. You can use other remoting software such as nomachine to avoid this issue.
2026-10-02 14:47:10.976 (   1.087s) [    7FFFF7F83780]vtkOSOpenGLRenderWindow:152   WARN| libOSMesa not found. It appears that OSMesa is not installed in your system. Please install the OSMesa library from your distribution's package manager.
Segmentation fault         ./test.py
```
