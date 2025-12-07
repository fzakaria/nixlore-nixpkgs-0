From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helium-browser: init at 0.7.1.1
Date: Sun, 07 Dec 2025 13:06:15 +0000
Message-ID: <468671.rc2596296120@nixpkgs.nixlore.dev>
In-Reply-To: <468671.patch.e1687bea43ce@nixpkgs.nixlore.dev>
References: <468671@nixpkgs.nixlore.dev> <468671.patch.e1687bea43ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468671#discussion_r2596296120
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/helium-browser/default.nix b/pkgs/applications/networking/browsers/helium-browser/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    gdk-pixbuf
> +    glib
> +    alsa-lib
> +    expat
> +    fontconfig
> +    freetype
> +  ];
> +

Missing `extraInstallCommands` to install desktop files and icons from the AppImage. Most AppImage packages extract and install the desktop file and icon to provide proper desktop integration. Example:
```nix
extraInstallCommands = 
  let
    appimageContents = appimageTools.extractType2 {
      inherit pname version src;
    };
  in
  ''
    install -m 444 -D ${appimageContents}/helium-browser.desktop $out/share/applications/helium-browser.desktop
    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/helium-browser.png $out/share/icons/hicolor/512x512/apps/helium-browser.png
    substituteInPlace $out/share/applications/helium-browser.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=helium-browser'
  '';
```
(Note: Adjust the paths based on the actual structure inside the AppImage)
```suggestion

  extraInstallCommands =
    let
      appimageContents = appimageTools.extractType2 {
        inherit pname version src;
      };
    in
    ''
      install -m 444 -D ${appimageContents}/helium-browser.desktop $out/share/applications/helium-browser.desktop
      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/helium-browser.png $out/share/icons/hicolor/512x512/apps/helium-browser.png
      substituteInPlace $out/share/applications/helium-browser.desktop \
        --replace-fail 'Exec=AppRun' 'Exec=helium-browser'
    '';
```
