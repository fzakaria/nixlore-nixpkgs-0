From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudita-center: init at 3.2.0
Date: Mon, 29 Sep 2025 01:41:17 +0000
Message-ID: <446727.rc2386501864@nixpkgs.nixlore.dev>
In-Reply-To: <446727.patch.89fe37f31dc9@nixpkgs.nixlore.dev>
References: <446727@nixpkgs.nixlore.dev> <446727.patch.89fe37f31dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446727#discussion_r2386501864
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mudita-center/package.nix b/pkgs/by-name/mu/mudita-center/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      wrapProgram $out/bin/mudita-center \
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +      mkdir -p $out/share/{applications,mudita-center}
> +      cp -a ${appimageContents}/{locales,resources} $out/share/mudita-center
> +      cp -a ${appimageContents}/usr/share/icons $out/share
> +      install -Dm 444 ${appimageContents}/mudita-center.desktop $out/share/applications
> +      substituteInPlace $out/share/applications/mudita-center.desktop \
> +      --replace-warn 'Exec=AppRun' 'Exec=${pname}'

```suggestion
      --replace-fail 'Exec=AppRun' 'Exec=mudita-center'
```
