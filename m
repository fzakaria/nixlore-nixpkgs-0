From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set cap_sys_nice capability
Date: Tue, 07 Apr 2026 08:57:21 +0000
Message-ID: <507419.rc3043915309@nixpkgs.nixlore.dev>
In-Reply-To: <507419.rc3042916391@nixpkgs.nixlore.dev>
References: <507419@nixpkgs.nixlore.dev> <507419.rc3042916391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507419#discussion_r3043915309
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -83,6 +83,13 @@ in
>        {
>          environment.systemPackages = [ cfg.package ];
>  
> +        security.wrappers.Hyprland = {
> +          owner = "root";
> +          group = "root";

It's indeed fine/not that unexpected to grant `cap_sys_nice` for this sort of things (KWin Wayland does the same). Ideally we would have a reference to upstream doc/code mentioning this needs to help people reviewing it later :)
