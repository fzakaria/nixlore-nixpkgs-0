From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 23:16:44 +0000
Message-ID: <509450.rc3107666744@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3107573010@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3107573010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107666744
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -39,8 +39,20 @@ in
> [...]
> +    stateVersion = lib.mkStateVersionOption config "seerr" {
> +      "26.05" = ''
> +        Move {file}`/var/lib/private/jellyseerr/config` to
> +        {file}`/var/lib/private/seerr`, if you have not set
> +        {option}`services.seerr.configDir`. (If you have set
> +        {option}`services.seerr.configDir`, you should also have forced
> +        {option}`systemd.services.seerr.serviceConfig.StateDirectory`, and in
> +        that case `stateVersion` does not affect your configuration.)

I'll defer to the module maintainers on this one, if they have an opinion.
