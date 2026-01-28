From: "Niahex" <Niahex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Wed, 28 Jan 2026 03:37:50 +0000
Message-ID: <448456.c3808769708@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3808769708
X-GitHub-Login: Niahex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I just kind of threw that out there. It needs a tweak for everything to work.
I'm warning you, it's a total mess. I’ll let you handle it and make it presentable.


Flake : input for mesa :
```
inputs = {
  mesa-good.url = "github:nixos/nixpkgs?ref=599ddd2b79331c1e6153e1659bdaab65d62c4c82";
  nixpkgs-master.url = "github:nixos/nixpkgs/master";
};
```

Gpu :
```
{
  lib,
  config,
  pkgs,
  inputs,
  ...
}: let
  pkgs-master = inputs.nixpkgs-master.legacyPackages.${pkgs.system};
in {
  config = {
    # ===== KERNEL =====
    boot.kernelPackages = pkgs.linuxPackages_6_18;
    boot.kernelModules = ["amdgpu"]; # initrd
    boot.kernelParams = [
      "amdgpu.ppfeaturemask=0xf7fff" # PRIMARY FIX : Disable unstable PowerPlay features
      "amdgpu.dcdebugmask=0x10" # SECONDARY : Disable Panel Self Refresh
    ];

    hardware = {
      graphics = {
        enable = true;
        enable32Bit = true;

        extraPackages = with pkgs; [
          mesa
          mesa.opencl
          vulkan-loader
          vulkan-validation-layers
          vulkan-tools
          wayland
          # ROCm 7.1.1 from master
          pkgs-master.rocmPackages.clr.icd # OpenCL loader
          pkgs-master.rocmPackages.clr # HIP & OpenCL implementation (Critical for DaVinci)
          pkgs-master.rocmPackages.rocm-runtime
          libva
        ];
      };

      enableRedistributableFirmware = true; # For RDNA4 firmware
    };

    # ===== TOOLS =====
    environment.systemPackages = with pkgs-master.rocmPackages; [
      rocminfo
      rocm-smi
    ];

    # ===== XSERVER =====
    services.xserver.videoDrivers = ["amdgpu"];

    # ===== ENVIRONMENT VARIABLES =====
    environment.sessionVariables = {
      # Video acceleration (VAAPI)
      RUSTICL_ENABLE = "radeonsi";
      AMD_VULKAN_ICD = "RADV";
      LIBVA_DRIVER_NAME = "radeonsi";
      __GLX_VENDOR_LIBRARY_NAME = "mesa";

      # Explicit Vulkan ICDs (Stability fix from nwidgets)
      VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json";

      # Critical for apps to find the GPU driver libraries (Stability fix from nwidgets)
      LD_LIBRARY_PATH = ["/run/opengl-driver/lib"];
    };

    users.users.nia.extraGroups = ["render" "video"];
  };
}
```

Custom build for davinci :
```
{
  stdenv,
  lib,
  cacert,
  curl,
  runCommandLocal,
  unzip,
  appimageTools,
  addDriverRunpath,
  dbus,
  libGLU,
  xorg,
  buildFHSEnv,
  bash,
  writeText,
  ocl-icd,
  xkeyboard_config,
  glib,
  libarchive,
  libxcrypt,
  python3,
  aprutil,
  makeDesktopItem,
  copyDesktopItems,
  jq,
  studioVariant ? false,
  common-updater-scripts,
  writeShellApplication,
}: let
  davinci = (
    stdenv.mkDerivation rec {
      pname = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
      version = "20.2.3";

      nativeBuildInputs = [
        appimageTools.appimage-exec
        addDriverRunpath
        copyDesktopItems
        unzip
      ];

      # Pretty sure, there are missing dependencies ...
      buildInputs = [
        libGLU
        xorg.libXxf86vm
      ];

      src =
        runCommandLocal "${pname}-src.zip"
        rec {
          outputHashMode = "recursive";
          outputHashAlgo = "sha256";
          outputHash =
            if studioVariant
            then "sha256-5wt5bPJez3FiRzJrC8pzbfqa6BrYMsJJptXBC+ZwzlE="
            else "sha256-puw87PuynP2P5VfoJ+7aQATal07orQICPwx2oNgj1eQ=";

          impureEnvVars = lib.fetchers.proxyImpureEnvVars;

          nativeBuildInputs = [
            curl
            jq
          ];

          # ENV VARS
          SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

          # Get linux.downloadId from HTTP response on https://www.blackmagicdesign.com/products/davinciresolve
          REFERID = "263d62f31cbb49e0868005059abcb0c9";
          DOWNLOADSURL = "https://www.blackmagicdesign.com/api/support/us/downloads.json";
          SITEURL = "https://www.blackmagicdesign.com/api/register/us/download";
          PRODUCT = "DaVinci Resolve${lib.optionalString studioVariant " Studio"}";
          VERSION = version;

          USERAGENT = builtins.concatStringsSep " " [
            "User-Agent: Mozilla/5.0 (X11; Linux ${stdenv.hostPlatform.linuxArch})"
            "AppleWebKit/537.36 (KHTML, like Gecko)"
            "Chrome/77.0.3865.75"
            "Safari/537.36"
          ];

          REQJSON = builtins.toJSON {
            "firstname" = "NixOS";
            "lastname" = "Linux";
            "email" = "someone@nixos.org";
            "phone" = "+31 71 452 5670";
            "country" = "nl";
            "street" = "-";
            "state" = "Province of Utrecht";
            "city" = "Utrecht";
            "product" = PRODUCT;
          };
        }
        ''
          DOWNLOADID=$(
            curl --silent --compressed "$DOWNLOADSURL" \
              | jq --raw-output '.downloads[] | .urls.Linux?[]? | select(.downloadTitle | test("^'"$PRODUCT $VERSION"'( Update)?$")) | .downloadId'
          )
          echo "downloadid is $DOWNLOADID"
          test -n "$DOWNLOADID"
          RESOLVEURL=$(curl \
            --silent \
            --header 'Host: www.blackmagicdesign.com' \
            --header 'Accept: application/json, text/plain, */*' \
            --header 'Origin: https://www.blackmagicdesign.com' \
            --header "$USERAGENT" \
            --header 'Content-Type: application/json;charset=UTF-8' \
            --header "Referer: https://www.blackmagicdesign.com/support/download/$REFERID/Linux" \
            --header 'Accept-Encoding: gzip, deflate, br' \
            --header 'Accept-Language: en-US,en;q=0.9' \
            --header 'Authority: www.blackmagicdesign.com' \
            --header 'Cookie: _ga=GA1.2.1849503966.1518103294; _gid=GA1.2.953840595.1518103294' \
            --data-ascii "$REQJSON" \
            --compressed \
            "$SITEURL/$DOWNLOADID")
          echo "resolveurl is $RESOLVEURL"

          curl \
            --retry 3 --retry-delay 3 \
            --header "Upgrade-Insecure-Requests: 1" \
            --header "$USERAGENT" \
            --header "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8" \
            --header "Accept-Language: en-US,en;q=0.9" \
            --compressed \
            "$RESOLVEURL" \
            > $out
        '';

      # The unpack phase won't generate a directory
      sourceRoot = ".";

      installPhase = let
        appimageName = "DaVinci_Resolve_${lib.optionalString studioVariant "Studio_"}${version}_Linux.run";
      in ''
        runHook preInstall

        export HOME=$PWD/home
        mkdir -p $HOME

        mkdir -p $out
        test -e ${lib.escapeShellArg appimageName}
        appimage-exec.sh -x $out ${lib.escapeShellArg appimageName}

        mkdir -p $out/{"Apple Immersive/Calibration",configs,DolbyVision,easyDCP,Extras,Fairlight,GPUCache,logs,Media,"Resolve Disk Database",.crashreport,.license,.LUT}
        runHook postInstall
      '';

      dontStrip = true;

      postFixup = ''
        for program in $out/bin/*; do
          isELF "$program" || continue
          addDriverRunpath "$program"
        done

        for program in $out/libs/*; do
          isELF "$program" || continue
          if [[ "$program" != *"libcudnn_cnn_infer"* ]];then
            echo $program
            addDriverRunpath "$program"
          fi
        done
        ln -s $out/libs/libcrypto.so.1.1 $out/libs/libcrypt.so.1
      '';

      desktopItems = [
        (makeDesktopItem {
          name = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
          desktopName = "Davinci Resolve${lib.optionalString studioVariant " Studio"}";
          genericName = "Video Editor";
          exec = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
          icon = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
          comment = "Professional video editing, color, effects and audio post-processing";
          categories = [
            "AudioVideo"
            "AudioVideoEditing"
            "Video"
            "Graphics"
          ];
          startupWMClass = "resolve";
        })
      ];
    }
  );
in
  buildFHSEnv {
    inherit (davinci) pname version;

    targetPkgs = pkgs:
      with pkgs; [
        alsa-lib
        aprutil
        bzip2
        davinci
        dbus
        expat
        fontconfig
        freetype
        glib
        libGL
        libGLU
        libarchive
        libcap
        librsvg
        libtool
        libuuid
        libxcrypt # provides libcrypt.so.1
        libxkbcommon
        nspr
        ocl-icd
        opencl-headers
        python3
        python3.pkgs.numpy
        udev
        xdg-utils # xdg-open needed to open URLs
        xorg.libICE
        xorg.libSM
        xorg.libX11
        xorg.libXcomposite
        xorg.libXcursor
        xorg.libXdamage
        xorg.libXext
        xorg.libXfixes
        xorg.libXi
        xorg.libXinerama
        xorg.libXrandr
        xorg.libXrender
        xorg.libXt
        xorg.libXtst
        xorg.libXxf86vm
        xorg.libxcb
        xorg.xcbutil
        xorg.xcbutilimage
        xorg.xcbutilkeysyms
        xorg.xcbutilrenderutil
        xorg.xcbutilwm
        xorg.xkeyboardconfig
        zlib
      ];

    extraPreBwrapCmds = lib.optionalString studioVariant ''
      mkdir -p ~/.local/share/DaVinciResolve/license || exit 1
      mkdir -p ~/.local/share/DaVinciResolve/Extras || exit 1
    '';

    extraBwrapArgs = lib.optionals studioVariant [
      ''--bind "$HOME"/.local/share/DaVinciResolve/license ${davinci}/.license''
      ''--bind "$HOME"/.local/share/DaVinciResolve/Extras ${davinci}/Extras''
    ];

    runScript = "${bash}/bin/bash ${writeText "davinci-wrapper" ''
      export QT_XKB_CONFIG_ROOT="${xkeyboard_config}/share/X11/xkb"
      export QT_PLUGIN_PATH="${davinci}/libs/plugins:$QT_PLUGIN_PATH"
      export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib:/usr/lib32:${davinci}/libs
      ${davinci}/bin/resolve
    ''}";

    extraInstallCommands = ''
      mkdir -p $out/share/applications $out/share/icons/hicolor/128x128/apps
      ln -s ${davinci}/share/applications/*.desktop $out/share/applications/
      ln -s ${davinci}/graphics/DV_Resolve.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}.png
    '';

    passthru =
      {
        inherit davinci;
      }
      // lib.optionalAttrs (!studioVariant) {
        updateScript = lib.getExe (writeShellApplication {
          name = "update-davinci-resolve";
          runtimeInputs = [
            curl
            jq
            common-updater-scripts
          ];
          text = ''
            set -o errexit
            drv=pkgs/by-name/da/davinci-resolve/package.nix
            currentVersion=${lib.escapeShellArg davinci.version}
            downloadsJSON="$(curl --fail --silent https://www.blackmagicdesign.com/api/support/us/downloads.json)"

            latestLinuxVersion="$(echo "$downloadsJSON" | jq '[.downloads[] | select(.urls.Linux) | .urls.Linux[] | select(.downloadTitle | test("DaVinci Resolve")) | .downloadTitle]' | grep -oP 'DaVinci Resolve \K\d+\.\d+(\.\d+)?' | sort | tail -n 1)"
            update-source-version davinci-resolve "$latestLinuxVersion" --source-key=davinci.src

            # Since the standard and studio both use the same version we need to reset it before updating studio
            sed -i -e "s/""$latestLinuxVersion""/""$currentVersion""/" "$drv"

            latestStudioLinuxVersion="$(echo "$downloadsJSON" | jq '[.downloads[] | select(.urls.Linux) | .urls.Linux[] | select(.downloadTitle | test("DaVinci Resolve")) | .downloadTitle]' | grep -oP 'DaVinci Resolve Studio \K\d+\.\d+(\.\d+)?' | sort | tail -n 1)"
            update-source-version davinci-resolve-studio "$latestStudioLinuxVersion" --source-key=davinci.src
          '';
        });
      };

    meta = {
      description = "Professional video editing, color, effects and audio post-processing";
      homepage = "https://www.blackmagicdesign.com/products/davinciresolve";
      license = lib.licenses.unfree;
      maintainers = with lib.maintainers; [
        amarshall
        XBagon
      ];
      platforms = ["x86_64-linux"];
      sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
      mainProgram = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
    };
  }
```
default davinci :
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
