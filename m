From: "pmakholm" <pmakholm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/labwc: add withUWSM setting
Date: Wed, 14 Oct 2026 14:35:51 +0000
Message-ID: <574018.rc4272184901@nixpkgs.nixlore.dev>
In-Reply-To: <574018.rc4271996744@nixpkgs.nixlore.dev>
References: <574018@nixpkgs.nixlore.dev> <574018.rc4271996744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574018#discussion_r4272184901
X-GitHub-Login: pmakholm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/labwc.nix b/nixos/modules/programs/wayland/labwc.nix
> @@ -14,6 +14,17 @@ in
> [...]
>      package = lib.mkPackageOption pkgs "labwc" { };
> +
> +    withUWSM = lib.mkEnableOption null // {
> +      default = false;
> +      example = true;
> +      description = ''
> +        Launch labwc with the UWSM (Universal Wayland Session Manager) session manager.
> +        This has improved systemd support and is recommended for most users.

The default value was mainly chosen to match the two existing withUWSM options (i.e. `programs.pinnacle.withUWSM` and `programs.hyprland.withUWSM`) with the description partly taken from hyprland.

The hyprland options indicates that some configuration changes might be needed if enabling withUWSM. this might explain why it is off by default. Pinnacle has had the option since first commit.

I'm fine with either way, but enabling it by default would be a change for existing users.
