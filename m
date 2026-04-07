From: "ErrorNoInternet" <ErrorNoInternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set cap_sys_nice capability
Date: Tue, 07 Apr 2026 08:29:58 +0000
Message-ID: <507419.rc3043774496@nixpkgs.nixlore.dev>
In-Reply-To: <507419.rc3042916391@nixpkgs.nixlore.dev>
References: <507419@nixpkgs.nixlore.dev> <507419.rc3042916391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507419#discussion_r3043774496
X-GitHub-Login: ErrorNoInternet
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

Nope, it just makes the wrapper program owned by root. Running `Hyprland` as a user still makes it run under that user.
