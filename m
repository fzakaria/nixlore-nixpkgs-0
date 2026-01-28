From: "remdrivet" <remdrivet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad-wayland: FreeCAD starts, but no 3D rendering (e.g. the part view remains blank white)
Date: Wed, 28 Jan 2026 17:46:14 +0000
Message-ID: <468456.c3812840985@nixpkgs.nixlore.dev>
In-Reply-To: <468456@nixpkgs.nixlore.dev>
References: <468456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468456#issuecomment-3812840985
X-GitHub-Login: remdrivet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this fix on my system running (at the time of writing) latest unstable NixOS/nixpkgs via flake on my Nvidia Optimus Prime system and with this fix, freecad won't run in prime offload at all, does never show up in nvidia-smi. Without this fix, it does work in offload, shows up in nvidia-smi but does not render anything in the workspace.
I tried adding the offload script variables as --prefixe's like this

```
freecadWayland = pkgs.symlinkJoin {
    name = "freecad-wayland-fix";
    paths = [
      pkgs.freecad-wayland
    ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/FreeCAD \
        --prefix MESA_LOADER_DRIVER_OVERRIDE : zink \
        --prefix __EGL_VENDOR_LIBRARY_FILENAMES : ${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json \
        --prefix __NV_PRIME_RENDER_OFFLOAD : 1 \
        --prefix __NV_PRIME_RENDER_OFFLOAD_PROVIDER : NVIDIA-G0 \
        --prefix __GLX_VENDOR_LIBRARY_NAME : nvidia \
        --prefix __VK_LAYER_NV_optimus : NVIDIA_only \
    '';
  };
```

Worth to try with out knowing what Im doing. Did not work. Still runs FreeCAD on my intel iGPU.

EDIT:
I got it working with:
```
freecadWayland = pkgs.symlinkJoin {
    name = "freecad-wayland-fix";
    paths = [
      pkgs.freecad-wayland
    ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/FreeCAD \
        --prefix __GLX_VENDOR_LIBRARY_NAME : mesa \
        --prefix __EGL_VENDOR_LIBRARY_FILENAMES : ${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json \
        --prefix MESA_LOADER_DRIVER_OVERRIDE : zink \
        --prefix GALLIUM_DRIVER : zink \
        --prefix LIBGL_KOPPER_DRI2 : 1 \
    '';
  };
```
