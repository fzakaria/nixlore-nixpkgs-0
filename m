From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: fix desktop icons and mime integration
Date: Sun, 18 Jan 2026 05:59:22 +0000
Message-ID: <481233.rc2702146631@nixpkgs.nixlore.dev>
In-Reply-To: <481233.patch.3a6f91205bee@nixpkgs.nixlore.dev>
References: <481233@nixpkgs.nixlore.dev> <481233.patch.3a6f91205bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481233#discussion_r2702146631
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -73,8 +74,15 @@ let
> [...]
> +          for size in 16 32 48 64 128 256 512; do
> +            install -Dm644 icon/charles_icon$size.png $out/share/icons/hicolor/''${size}x''${size}/apps/${iconName}.png
> +          done
> +          install -Dm644 icon/charles_icon.svg $out/share/icons/hicolor/scalable/apps/${iconName}.svg
> +        else
> +          mkdir -p $out/share/icons
> +          cp -r icon $out/share/icons/hicolor
> +        fi

The version comparison uses a hardcoded string "3.12.3" instead of using the version variable directly. This approach is fragile because if the charles3 package is updated to a different version in the future (e.g., 3.12.4), this condition will no longer match. Consider using a more robust version comparison like `lib.versionOlder version "4.0"` to check if it's any Charles 3.x version, which would be more maintainable.
```suggestion
        ${if lib.versionOlder version "4.0" then ''
        for size in 16 32 48 64 128 256 512; do
          install -Dm644 icon/charles_icon$size.png $out/share/icons/hicolor/''${size}x''${size}/apps/${iconName}.png
        done
        install -Dm644 icon/charles_icon.svg $out/share/icons/hicolor/scalable/apps/${iconName}.svg
        '' else ''
        mkdir -p $out/share/icons
        cp -r icon $out/share/icons/hicolor
        ''}
```
