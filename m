From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: propagate libxcursor
Date: Sat, 21 Mar 2026 04:27:50 +0000
Message-ID: <501661.c4102231881@nixpkgs.nixlore.dev>
In-Reply-To: <501661@nixpkgs.nixlore.dev>
References: <501661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501661#issuecomment-4102231881
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch, thanks @bcdarwin

Since vtk_9_6, the macro VTK_HAVE_XCURSOR is set and exported in header file Utilities/X11/vtkX11Functions.h.
``` 
Utilities/X11/vtkX11Functions.h

...
#if VTK_HAVE_XCURSOR
#define vtkXcursorFilenameLoadCursor VTK_ABI_NAMESPACE_MANGLE(vtkXcursorFilenameLoadCursor)
#endif // VTK_HAVE_XCURSOR
...
```

If VTK_HAVE_XCURSOR is True, the vtk-cmake.config file should explicted require the target X11::XCURSOR when finding x11 library and its component (maybe a patch upstream). For now, we just propagate xcursor for vtk_9_6.
