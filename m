From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad-wayland: FreeCAD starts, but no 3D rendering (e.g. the part view remains blank white)
Date: Sun, 07 Dec 2025 11:10:46 +0000
Message-ID: <468456.c3621922432@nixpkgs.nixlore.dev>
In-Reply-To: <468456@nixpkgs.nixlore.dev>
References: <468456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468456#issuecomment-3621922432
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a stopgap fix, can you try the following:
```nix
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
    '';
  };
```
and replace `pkgs.freecad-wayland` with `freecadWayland` in your environment's packages.
