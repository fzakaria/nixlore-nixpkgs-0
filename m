From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: remove default enabling of LightDM and instead warn users
Date: Sat, 19 Jul 2025 15:38:08 +0000
Message-ID: <426678.rc2217350853@nixpkgs.nixlore.dev>
In-Reply-To: <426678.patch.17a2a4da4b72@nixpkgs.nixlore.dev>
References: <426678@nixpkgs.nixlore.dev> <426678.patch.17a2a4da4b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426678#discussion_r2217350853
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -769,9 +767,22 @@ in
> [...]
> +          || config.services.desktopManager.cosmic.enable
> +          || config.services.xserver.desktopManager.xfce.enable
> +        );
>        in
> -      mkIf (default) (mkDefault true);
> +      lib.mkIf (noDisplayManager && hasDesktopEnvironment) (
> +        lib.warn ''
> +          Xserver and a desktop environment is configured but no diplay manager (aka login manager) is enabled.

This should use module system level `warnings` probably. Also, there should be a way to opt out of the warning, as that's a setup some users actually want.

Also, wording nits: 
- "X server", but generally I'd just say "graphical session", as Wayland sessions are also covered
- "diSplay" manager
- "this system", otherwise the reference is unclear
- "all desktop sessions" (all lower case), though I'd also say "graphical session" here
