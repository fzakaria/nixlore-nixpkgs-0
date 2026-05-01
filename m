From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: plasma-login-manager fixes
Date: Fri, 01 May 2026 01:21:08 +0000
Message-ID: <504074.rc3171651488@nixpkgs.nixlore.dev>
In-Reply-To: <504074.patch.4be57b07f9a4@nixpkgs.nixlore.dev>
References: <504074@nixpkgs.nixlore.dev> <504074.patch.4be57b07f9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504074#discussion_r3171651488
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/plasma-login-manager.nix b/nixos/modules/services/display-managers/plasma-login-manager.nix
> @@ -65,6 +65,16 @@ in
> [...]
> +      ) "${dmcfg.sessionData.desktops}/share";
> +    };
> +
> +    systemd.user.services.plasma-login = {
> +      overrideStrategy = "asDropin";
> +      environment.XDG_DATA_DIRS = lib.mkIf (
> +        dmcfg.sessionPackages != [ ]
> +      ) "${dmcfg.sessionData.desktops}/share";

Since this overrides `XDG_DATA_DIRS`, how are we recommended to use wallpaper plugins now? I had mine in `environment.systemPackages` and it was accessible to p-l-m through `XDG_DATA_DIRS`.
