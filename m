From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Tue, 05 May 2026 05:38:49 +0000
Message-ID: <509450.rc3186249790@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3148928213@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3148928213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3186249790
X-GitHub-Login: rhendric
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

I agree there's some unfortunate ambiguity in the term `stateVersion` — is it the version of the format of the state, or the version of Nixpkgs corresponding to the format of the state? From a naming perspective I'd rather rename `system.stateVersion` to `system.stateNixpkgsVersion` or something, but not even I want to see that knob get a fresh coat of paint.

How about `stateRevision`, for the new pattern?
