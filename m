From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: Fails to render due to broken EGL implementation
Date: Wed, 28 Jan 2026 18:21:50 +0000
Message-ID: <484257.c3813036892@nixpkgs.nixlore.dev>
In-Reply-To: <484257@nixpkgs.nixlore.dev>
References: <484257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484257#issuecomment-3813036892
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coin3d is at version 4.0.6 in unstable. The linked coin bug is also the cause of a crash, not a failure to render. What makes you think it's that bug? Or are you referring to some other information discussed there?

This sounds like the same thing as #468456. Can you try the workaround from that thread?

```
  freecad-fixed = pkgs.symlinkJoin {
    name = "freecad-wayland-fix";
    paths = [ pkgs.freecad-wayland ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/FreeCAD \
        --prefix MESA_LOADER_DRIVER_OVERRIDE : zink \
        --prefix __EGL_VENDOR_LIBRARY_FILENAMES : ${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json
    '';
  };
```
