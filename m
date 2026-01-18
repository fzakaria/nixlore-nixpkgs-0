From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: fix desktop icons and mime integration
Date: Sun, 18 Jan 2026 06:48:30 +0000
Message-ID: <481233.rc2702168256@nixpkgs.nixlore.dev>
In-Reply-To: <481233.patch.3a6f91205bee@nixpkgs.nixlore.dev>
References: <481233@nixpkgs.nixlore.dev> <481233.patch.3a6f91205bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481233#discussion_r2702168256
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -73,8 +74,19 @@ let
> [...]
> +          done
> +          install -Dm644 icon/charles_icon.svg $out/share/icons/hicolor/scalable/apps/${iconName}.svg
> +        else
> +          mkdir -p $out/share/icons
> +          cp -r icon $out/share/icons/hicolor
> +          if [ -d "etc/mime" ]; then
> +            mkdir -p $out/share/mime/packages
> +            install -Dm644 etc/mime/*.xml $out/share/mime/packages/

The wildcard expansion `etc/mime/*.xml` could potentially fail if the directory exists but contains no XML files, as the glob would expand to the literal string rather than matching files. While this scenario is unlikely given the upstream tarballs should contain these files, consider using a more robust pattern such as a for loop with nullglob semantics or verifying file existence to make the installation more resilient to unexpected upstream changes.
```suggestion
            for fn in etc/mime/*.xml; do
              if [ -e "$fn" ]; then
                install -Dm644 "$fn" "$out/share/mime/packages/$(basename "$fn")"
              fi
            done
```
