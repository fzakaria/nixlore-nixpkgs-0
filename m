From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 13 Jan 2026 18:50:51 +0000
Message-ID: <479368.rc2687660325@nixpkgs.nixlore.dev>
In-Reply-To: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2687660325
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +      [Desktop Entry]
> +      Name=Hytale Launcher
> +      Exec=hytale-launcher
> +      Type=Application
> +      Categories=Game;
> +      Terminal=false
> +      EOF
> +    '';

Nit: convert to `makeDesktopItem`

This requires either adding `rec` to the builder, or declaring the desktop item outside of the builder.

```suggestion
    desktopItem = makeDesktopItem {
      name = "hytale-launcher";
      exec = "hytale-launcher";
      desktopName = "Hytale Launcher";
      categories = [ "Game" ];
      terminal = false;
    };

    extraInstallCommands = ''
      install -Dm444 "${desktopItem}/share/applications/hytale-launcher.desktop" "$out/share/applications/hytale-launcher.desktop"
    '';
```
