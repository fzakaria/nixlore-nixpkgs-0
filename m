From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ersatztv: fix mismatch between environment type firewall port
Date: Tue, 25 Nov 2025 21:31:42 +0000
Message-ID: <464794.rc2561501469@nixpkgs.nixlore.dev>
In-Reply-To: <464794.patch.8a26a5c546a2@nixpkgs.nixlore.dev>
References: <464794@nixpkgs.nixlore.dev> <464794.patch.8a26a5c546a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464794#discussion_r2561501469
X-GitHub-Login: ambroisie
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

Does ErsatzTV avtually expect any list/attrsets in its environment variables? The option type doesn't allow them anyway so this is dead code.
