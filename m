From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: fix greeter
Date: Sat, 09 May 2026 15:01:34 +0000
Message-ID: <517777.rc3213313058@nixpkgs.nixlore.dev>
In-Reply-To: <517777.patch.13759bea6c03@nixpkgs.nixlore.dev>
References: <517777@nixpkgs.nixlore.dev> <517777.patch.13759bea6c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517777#discussion_r3213313058
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -333,26 +355,32 @@ in
> [...]
> -      ]
> -      ++ [ "${gdm}/share/gdm/greeter-dconf-defaults" ];
> +    programs.dconf.profiles.gdm.databases = [
> +      {
> +        settings."org/gnome/desktop/session" = {
> +          session-name = "gnome-login";
> +        };
> +      }

this is already part of `"${gdm}/share/gdm/greeter-dconf-defaults"` included below.
