From: "allout58" <allout58@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ersatztv: fix mismatch between environment type firewall port
Date: Tue, 25 Nov 2025 21:44:07 +0000
Message-ID: <464794.rc2561548890@nixpkgs.nixlore.dev>
In-Reply-To: <464794.rc2561501469@nixpkgs.nixlore.dev>
References: <464794@nixpkgs.nixlore.dev> <464794.rc2561501469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464794#discussion_r2561548890
X-GitHub-Login: allout58
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -108,7 +112,15 @@ in
>            ETV_CONFIG_FOLDER = "/var/lib/ersatztv/config";
>            ETV_TRANSCODE_FOLDER = "/var/lib/ersatztv/transcode";
>          }
> -        // cfg.environment;
> +        // (lib.mapAttrs (
> +          _: s:
> +          if (lib.isAttrs s || lib.isList s) then

Unsure about ErsatzTV, but I'll strip that out for now, copied this from paperless without thinking about it too much
