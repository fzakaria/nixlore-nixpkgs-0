From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Mon, 01 Jun 2026 14:22:07 +0000
Message-ID: <523332.c4593477664@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4593477664
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `${pkgs.gdm}/share` is already part of `config.services.displayManager.generic.environment.XDG_DATA_DIRS`:
> 
> [nixpkgs/nixos/modules/services/display-managers/gdm.nix](https://github.com/NixOS/nixpkgs/blob/51d3e39639350785a0eca8fe73037a825cedb23f/nixos/modules/services/display-managers/gdm.nix#L233-L241)
> 
> Lines 233 to 241 in [51d3e39](/NixOS/nixpkgs/commit/51d3e39639350785a0eca8fe73037a825cedb23f)
>  XDG_DATA_DIRS = lib.makeSearchPath "share" ( 
>    [ 
>      gdm # for gnome-login.session 
>      config.services.displayManager.sessionData.desktops 
>      pkgs.gnome-control-center # for accessibility icon 
>      pkgs.adwaita-icon-theme 
>      pkgs.hicolor-icon-theme # empty icon theme as a base 
>    ] 
>    ++ cfg.extraPackages 
> 
> (and thus, it should already appear in the rendered `gdm-launch-environment-env-conf`)

Ah - I'm not sure what I changed then that made it work but yeah that seems to work properly without including it explicitly. I thought I had already tested that exact configuration without it working but maybe I just made a mistake somewhere? Not sure. Either way, works for me - I'll edit my original comments to avoid confusing people reading this issue. Hope your PR gets merged shortly!
