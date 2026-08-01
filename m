From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magnetic-catppuccin-gtk: bring back package at 1.0.1
Date: Sat, 01 Aug 2026 19:49:44 +0000
Message-ID: <547916.rc3696490810@nixpkgs.nixlore.dev>
In-Reply-To: <547916.patch.f443c19ffe48@nixpkgs.nixlore.dev>
References: <547916@nixpkgs.nixlore.dev> <547916.patch.f443c19ffe48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547916#discussion_r3696490810
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix b/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out/share/themes
> +
> +      BATCH_MODE=true ./themes/install.sh \
> +        --name ${pname} \
> +        ${toString (map (x: "--theme " + x) accent)} \

This has been renamed to `--accent`:
```
-a, --accent VARIANT    Specify theme accent variant(s) [default|blue|flamingo|green|grey|lavender|maroon|mauve|peach|pink|red|rosewater|sapphire|sky|teal|yellow|all] (Default: accent)
```
