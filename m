From: "tom-ricci" <tom-ricci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Fri, 06 Feb 2026 09:02:27 +0000
Message-ID: <448456.c3858926382@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3858926382
X-GitHub-Login: tom-ricci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kitt3120 I'm using your configuration from https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3453859659, however when I open Resolve, I'm met with a window that says "Unsupported GPU Processing Mode"

https://github.com/user-attachments/assets/591397d9-0dea-442c-8245-14bc67f138e0

If I click "Update Configuration", I'm taken to a page where there are no GPU processing modes nor GPUs I can select.

https://github.com/user-attachments/assets/45dde69a-4038-45c9-8a23-f79323e9d74b

My first thought is that I have a driver version issue since my flake's main nixpkgs channel is 25.11, however I also added unstable to my inputs and swapped out `pkgs` for `pkgs-unstable` for everything in your configuration...not sure.

Edit: swapped out `pkgs.mesa` and `pkgs.pkgsi686Linux.mesa` from https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/hardware/graphics.nix with their respective unstable versions, and I'm still receiving the same "Unsupported GPU Processing Mode" and no modes/GPUs to select in the settings.

Edit 2: After checking the wiki I found out about the `hardware.amdgpu.opencl.enable` option. Setting that to true fixed it for me! And I can even use it properly and edit and render videos 😃

For reference, this is what I have for my graphics config and for Resolve:
```
# amdgpu.nix
{
  lib,
  config,
  options,
  pkgs,
  pkgs-unstable,
  ...
}:
{

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.amdgpu.opencl.enable = true;

  boot.kernelParams = [
    "amdgpu.ppfeaturemask=0xffffffff"
  ];

}
```
```
# resolve/default.nix
{
  pkgs-unstable,
  inputs,
  lib,
  ...
}:

let
  studio-variant = false;
  mesa-good-pkg = inputs.mesa-davinci.legacyPackages.x86_64-linux.mesa;
  original =
    if studio-variant then pkgs-unstable.davinci-resolve-studio else pkgs-unstable.davinci-resolve;
  davinci = original.passthru.davinci;
  davinci-fixed = pkgs-unstable.buildFHSEnv {
    pname = davinci.pname;
    version = davinci.version;

    # original.extraPreBwrapCmds is exposed, but it does not respect our studio-variant flag, so we inline it here:
    extraPreBwrapCmds = lib.optionalString studio-variant ''
      mkdir -p ~/.local/share/DaVinciResolve/license || exit 1
      mkdir -p ~/.local/share/DaVinciResolve/Extras || exit 1
    '';

    # original.extraBwrapArgs is exposed, but it does not respect our studio-variant flag, so we inline it here:
    extraBwrapArgs = lib.optionals studio-variant [
      ''--bind "$HOME"/.local/share/DaVinciResolve/license ${davinci}/.license''
      ''--bind "$HOME"/.local/share/DaVinciResolve/Extras ${davinci}/Extras''
    ];

    runScript = "${pkgs-unstable.bash}/bin/bash ${pkgs-unstable.writeText "davinci-wrapper-goodmesa" ''
      export QT_XKB_CONFIG_ROOT="${pkgs-unstable.xkeyboard_config}/share/X11/xkb"
      export QT_PLUGIN_PATH="${davinci}/libs/plugins:$QT_PLUGIN_PATH"

      export LD_LIBRARY_PATH=${mesa-good-pkg}/lib:${mesa-good-pkg}/lib/dri:$LD_LIBRARY_PATH
      export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib:/usr/lib32:${davinci}/libs

      exec ${davinci}/bin/resolve
    ''}";

    # we inline extraInstallCommands instead of referencing orig.extraInstallCommands, as it is not exposed
    extraInstallCommands = ''
      mkdir -p $out/share/applications $out/share/icons/hicolor/128x128/apps
      ln -s ${davinci}/share/applications/*.desktop $out/share/applications/
      ln -s ${davinci}/graphics/DV_Resolve.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studio-variant "-studio"}.png
    '';

    # we inline targetpkgs instead of referencing orig.targetpkgs, as it is not exposed
    targetPkgs = pkgs-unstable: [
      # our addition:
      mesa-good-pkg

      # original dependencies:
      pkgs-unstable.alsa-lib
      pkgs-unstable.aprutil
      pkgs-unstable.bzip2
      davinci
      pkgs-unstable.dbus
      pkgs-unstable.expat
      pkgs-unstable.fontconfig
      pkgs-unstable.freetype
      pkgs-unstable.glib
      pkgs-unstable.libGL
      pkgs-unstable.libGLU
      pkgs-unstable.libarchive
      pkgs-unstable.libcap
      pkgs-unstable.librsvg
      pkgs-unstable.libtool
      pkgs-unstable.libuuid
      pkgs-unstable.libxcrypt
      pkgs-unstable.libxkbcommon
      pkgs-unstable.nspr
      pkgs-unstable.ocl-icd
      pkgs-unstable.opencl-headers
      pkgs-unstable.python3
      pkgs-unstable.python3.pkgs.numpy
      pkgs-unstable.udev
      pkgs-unstable.xdg-utils
      pkgs-unstable.xorg.libICE
      pkgs-unstable.xorg.libSM
      pkgs-unstable.xorg.libX11
      pkgs-unstable.xorg.libXcomposite
      pkgs-unstable.xorg.libXcursor
      pkgs-unstable.xorg.libXdamage
      pkgs-unstable.xorg.libXext
      pkgs-unstable.xorg.libXfixes
      pkgs-unstable.xorg.libXi
      pkgs-unstable.xorg.libXinerama
      pkgs-unstable.xorg.libXrandr
      pkgs-unstable.xorg.libXrender
      pkgs-unstable.xorg.libXt
      pkgs-unstable.xorg.libXtst
      pkgs-unstable.xorg.libXxf86vm
      pkgs-unstable.xorg.libxcb
      pkgs-unstable.xorg.xcbutil
      pkgs-unstable.xorg.xcbutilimage
      pkgs-unstable.xorg.xcbutilkeysyms
      pkgs-unstable.xorg.xcbutilrenderutil
      pkgs-unstable.xorg.xcbutilwm
      pkgs-unstable.xorg.xkeyboardconfig
      pkgs-unstable.zlib
    ];

    passthru = original.passthru;
    meta = original.meta;
  };
in
{
  environment.systemPackages = with pkgs-unstable; [ davinci-fixed ];
}
```
Also, in my flake:
```
mesa-davinci.url = "github:nixos/nixpkgs?ref=599ddd2b79331c1e6153e1659bdaab65d62c4c82";
```
And `pkgs-unstable` comes from `github:nixos/nixpkgs/nixos-unstable`
