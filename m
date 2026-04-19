From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 23:15:11 +0000
Message-ID: <509450.rc3107664958@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3107570816@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3107570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107664958
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -39,8 +39,20 @@ in
>      configDir = lib.mkOption {
>        type = lib.types.path;
>        default = if useNewConfigLocation then "/var/lib/seerr/" else "/var/lib/jellyseerr/config";
> +      defaultText = lib.literalMD "{file}`/var/lib/seerr` (or {file}`/var/lib/jellyseerr/config` if {option}`system.stateVersion` < 26.05)";

Yeah, good points. No great answers here, but I'm leaning towards just `services.seerr.stateVersion` after all.
