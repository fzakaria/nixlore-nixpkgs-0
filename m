From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Mon, 19 Jan 2026 10:16:11 +0000
Message-ID: <478650.rc2704119176@nixpkgs.nixlore.dev>
In-Reply-To: <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev> <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#discussion_r2704119176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +        [ -d "$sizeDir" ] || continue
> +        for ext in png svg xpm; do
> +          if [ -f "$sizeDir/mscore.$ext" ]; then
> +            mv "$sizeDir/mscore.$ext" "$sizeDir/mscore-evo.$ext"
> +          fi
> +        done
> +      done
> +    fi

```suggestion
    for sizeDir in "$out"/share/icons/hicolor/*/apps/; do
      for ext in png svg xpm; do
        if [ -f "$sizeDir/mscore.$ext" ]; then
          mv "$sizeDir/mscore.$ext" "$sizeDir/mscore-evo.$ext"
        fi
      done
    done
```
