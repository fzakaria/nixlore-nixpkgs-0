From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: fix desktop icons and mime integration
Date: Sun, 18 Jan 2026 06:48:30 +0000
Message-ID: <481233.rc2702168252@nixpkgs.nixlore.dev>
In-Reply-To: <481233.patch.3a6f91205bee@nixpkgs.nixlore.dev>
References: <481233@nixpkgs.nixlore.dev> <481233.patch.3a6f91205bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481233#discussion_r2702168252
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -73,8 +74,19 @@ let
> [...]
> +        else
> +          mkdir -p $out/share/icons
> +          cp -r icon $out/share/icons/hicolor
> +          if [ -d "etc/mime" ]; then
> +            mkdir -p $out/share/mime/packages
> +            install -Dm644 etc/mime/*.xml $out/share/mime/packages/
> +          fi
> +        fi

This version comparison pattern using `toString` and string comparison in bash is unconventional and harder to understand than necessary. While functionally correct, the conversion of a Nix boolean to a string for bash comparison makes the code less maintainable. Consider using a more direct pattern, such as defining the install commands in separate Nix strings and conditionally selecting them, or restructuring to make the version logic clearer at the Nix level.
```suggestion
        ${if lib.versionOlder version "4.0" then ''
          for size in 16 32 48 64 128 256 512; do
            install -Dm644 icon/charles_icon$size.png $out/share/icons/hicolor/''${size}x''${size}/apps/${iconName}.png
          done
          install -Dm644 icon/charles_icon.svg $out/share/icons/hicolor/scalable/apps/${iconName}.svg
        '' else ''
          mkdir -p $out/share/icons
          cp -r icon $out/share/icons/hicolor
          if [ -d "etc/mime" ]; then
            mkdir -p $out/share/mime/packages
            install -Dm644 etc/mime/*.xml $out/share/mime/packages/
          fi
        ''}
```
