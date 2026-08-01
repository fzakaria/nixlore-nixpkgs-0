From: "Username404-59" <Username404-59@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magnetic-catppuccin-gtk: bring back package at 1.0.1
Date: Sat, 01 Aug 2026 22:47:18 +0000
Message-ID: <547916.rc3696838423@nixpkgs.nixlore.dev>
In-Reply-To: <547916.rc3696487248@nixpkgs.nixlore.dev>
References: <547916@nixpkgs.nixlore.dev> <547916.rc3696487248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547916#discussion_r3696838423
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix b/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +      runHook preInstall
> +
> +      mkdir -p $out/share/themes
> +
> +      BATCH_MODE=true ./themes/install.sh \
> +        --name ${pname} \
> +        ${toString (map (x: "--theme " + x) accent)} \
> +        ${lib.optionalString (shade != null) ("--color " + shade)} \

apparently the script [still supports the old --color](https://github.com/Fausto-Korpsvart/Catppuccin-GTK-Theme/blob/a0f69cc33299dc97267c3507fe8a001aecc46b0f/themes/lib/parser.sh#L98)
