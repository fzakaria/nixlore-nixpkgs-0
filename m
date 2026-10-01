From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boundary-desktop: init at 2.6.3
Date: Thu, 01 Oct 2026 03:35:54 +0000
Message-ID: <568712.rc4151582417@nixpkgs.nixlore.dev>
In-Reply-To: <568712.patch.8975977bc873@nixpkgs.nixlore.dev>
References: <568712@nixpkgs.nixlore.dev> <568712.patch.8975977bc873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568712#discussion_r4151582417
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boundary-desktop/package.nix b/pkgs/by-name/bo/boundary-desktop/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    rm $out/bin/boundary-desktop
> +    makeWrapper $out/lib/boundary-desktop/boundary-desktop $out/bin/boundary-desktop \
> +      --add-flags "--no-sandbox" \
> +      --set NIXOS_OZONE_WL 1 \
> +      --set ELECTRON_OZONE_PLATFORM_HINT wayland
> +
> +    runHook postInstall
> +  '';

```
  dontUnpack = true;
  dontBuild = true;
  dontPatchELF = true;
  dontWrapGApps = true;

  installPhase = ''
    runHook preInstall

    dpkg --fsys-tarfile $src | tar --extract
    rm -rf usr/share/lintian usr/share/doc

    mkdir -p $out
    mv usr/* $out/
    rmdir usr

    chmod -R g-w $out

    mkdir -p $out/share/icons/hicolor/256x256/apps
    mv $out/share/pixmaps/boundary-desktop.png $out/share/icons/hicolor/256x256/apps/
    rmdir $out/share/pixmaps || true

    runHook postInstall
  '';

  postFixup = ''
    rm $out/bin/boundary-desktop
    makeShellWrapper $out/lib/boundary-desktop/boundary-desktop $out/bin/boundary-desktop \
      "''${gappsWrapperArgs[@]}" \
      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
      --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          systemdLibs
          libglvnd
          mesa
          libgbm
          wayland
        ]
      } \
      --prefix LD_LIBRARY_PATH : $out/lib/boundary-desktop:${addDriverRunpath.driverLink}/lib \
      --suffix VK_ADD_DRIVER_FILES : "${addDriverRunpath.driverLink}/share/vulkan/icd.d" \
      --add-flags "--no-sandbox --disable-gpu-sandbox" \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer
--enable-wayland-ime=true}}"
  '';
```
