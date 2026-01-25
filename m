From: "Niahex" <Niahex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sun, 25 Jan 2026 22:28:02 +0000
Message-ID: <448456.c3797335207@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3797335207
X-GitHub-Login: Niahex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! Just a heads-up: with update #481349, everything is working with my RX 9060 XT. I tested it using a custom build.nix for DaVinci Resolve Studio 20.2.3 (customized for my specific use case), but I also confirmed that the standard Nixpkgs 20.2.3 package works perfectly too!

Hope this helps. The two key steps that allowed me to launch it were unsetting Rusticl and specifying the LD_LIBRARY_PATH with a specific version of mesa

```
{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: let
  mesa-good-pkgs = inputs.mesa-good.legacyPackages.x86_64-linux;

  ffmpeg-encoder-plugin = pkgs.stdenv.mkDerivation (finalAttrs: {
    pname = "ffmpeg-encoder-plugin";
    version = "1.2.1";

    src = pkgs.fetchFromGitHub {
      owner = "EdvinNilsson";
      repo = "ffmpeg_encoder_plugin";
      rev = "v${finalAttrs.version}";
      hash = "sha256-F4Q8YCXD5UldTwLbWK4nHacNPQ/B+4yLL96sq7xZurM=";
    };

    nativeBuildInputs = [pkgs.cmake];
    buildInputs = [pkgs.ffmpeg-full];

    installPhase = ''
      mkdir -p $out
      cp ffmpeg_encoder_plugin.dvcp $out/
    '';
  });

  davinci-overlay = final: prev: {
    davinci-resolve-studio = (final.callPackage ./build.nix {studioVariant = true;}).override (old: {
      buildFHSEnv = fhs: (
        let
          davinci = fhs.passthru.davinci.overrideAttrs (innerOld: {
            postFixup = ''
              ${innerOld.postFixup or ""}

              echo "--- Installing FFmpeg Plugin ---"
              mkdir -p $out/libs/IOPlugins/ffmpeg_encoder_plugin.dvcp.bundle/Contents/Linux-x86-64/
              cp ${ffmpeg-encoder-plugin}/ffmpeg_encoder_plugin.dvcp $out/libs/IOPlugins/ffmpeg_encoder_plugin.dvcp.bundle/Contents/Linux-x86-64/
            '';
          });
        in
          old.buildFHSEnv (fhs
            // {
              passthru = {inherit davinci;};
              targetPkgs = pkgs:
                (fhs.targetPkgs pkgs)
                ++ [
                  mesa-good-pkgs.mesa
                  pkgs.libGLU
                  pkgs.libGL
                  pkgs.python2
                  pkgs.alsa-lib
                  pkgs.alsa-plugins
                  pkgs.libpulseaudio
                  pkgs.libjack2
                  pkgs.ffmpeg-full
                  pkgs.libavif
                  pkgs.libheif
                  pkgs.libraw
                  pkgs.libpng
                  pkgs.libjpeg
                  pkgs.expat
                ];
              runScript = "${final.bash}/bin/bash ${final.writeText "davinci-wrapper" ''
                export RESOLVE_IO_EXTENSIONS_PATH="${davinci}/libs/IOPlugins"

                unset RUSTICL_ENABLE
                export ALSA_PLUGIN_DIRS="${pkgs.alsa-plugins}/lib/alsa-lib"
                export LD_LIBRARY_PATH=${pkgs.ffmpeg-full}/lib:${mesa-good-pkgs.mesa}/lib:${mesa-good-pkgs.mesa}/lib/dri:$LD_LIBRARY_PATH
                export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib:/usr/lib32:${davinci}/libs

                export QT_PLUGIN_PATH="${davinci}/libs/plugins:$QT_PLUGIN_PATH"
                unset QT_QPA_PLATFORM # Having this set to wayland causes issues
                export QT_QPA_PLATFORM=xcb
                export QT_XKB_CONFIG_ROOT="${pkgs.xkeyboard_config}/share/X11/xkb"

                exec ${davinci}/bin/resolve "$@"
              ''}";
            })
      );
    });
  };
in {
  nixpkgs.overlays = [davinci-overlay];
  hardware.decklink.enable = true;
  environment.systemPackages = [
    pkgs.davinci-resolve-studio
    pkgs.python2
    mesa-good-pkgs.mesa
    pkgs.ffmpeg-full
    pkgs.mediainfo
  ];

  environment.etc."asound.conf".text = ''
    pcm.!default pulse
    ctl.!default pulse
  '';
}

```

System metadata

    system: "x86_64-linux"
    host os: Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b
    multi-user?: yes
    sandbox: yes
    version: nix-env (Nix) 2.31.2+2
    channels(root): "nixos-unstable"
    nixpkgs: /nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source
