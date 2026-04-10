From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Fri, 10 Apr 2026 21:07:59 +0000
Message-ID: <428742.rc3066747249@nixpkgs.nixlore.dev>
In-Reply-To: <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r3066747249
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,108 +1,200 @@
> [...]
> +    cp -r dist/*/resources $out/share/github-desktop
> +
> +    makeWrapper ${lib.getExe electron} $out/bin/github-desktop \
> +      --add-flag $out/share/github-desktop/resources/app \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +      --inherit-argv0
> +
> +    runHook postInstall

```suggestion
    mkdir -p $out/share/icons/hicolor/512x512/apps
    ln -s $out/share/github-desktop/resources/app/static/icon-logo.png $out/share/icons/hicolor/512x512/apps/github-desktop.png

    runHook postInstall
```

You forgot to add an icon.
