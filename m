From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Mon, 27 Apr 2026 16:56:18 +0000
Message-ID: <509450.rc3148928213@nixpkgs.nixlore.dev>
In-Reply-To: <509450.patch.4a2b484ec82f@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.patch.4a2b484ec82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3148928213
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -39,8 +39,20 @@ in
> [...]
>        type = lib.types.path;
>        default = if useNewConfigLocation then "/var/lib/seerr/" else "/var/lib/jellyseerr/config";
> +      defaultText = lib.literalMD "{file}`/var/lib/seerr` (or {file}`/var/lib/jellyseerr/config` if {option}`services.seerr.stateVersion` < 1)";
>        description = "Config data directory";
>      };
> +
> +    stateVersion = lib.mkStateVersionOption config "Seerr" {
> +      "26.05" = ''

I know there was already discussion about this, but I think it’s really confusing that this is called `stateVersion` but doesn’t take the values of `system.stateVersion`, and that its definition involves values of the same format as `system.stateVersion` even though it doesn’t take those values, and the values that it does take don’t appear in the definition at all.
