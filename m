From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: fix malformed env vars
Date: Wed, 24 Dec 2025 16:54:26 +0000
Message-ID: <460609.rc2646050253@nixpkgs.nixlore.dev>
In-Reply-To: <460609.rc2514375625@nixpkgs.nixlore.dev>
References: <460609@nixpkgs.nixlore.dev> <460609.rc2514375625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460609#discussion_r2646050253
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -59,16 +59,16 @@ in
>              readOnly = true;
>            };
>            N8N_DIAGNOSTICS_ENABLED = lib.mkOption {
> -            type = with lib.types; coercedTo bool toString str;
> -            default = false;
> +            type = lib.types.str;
> +            default = "false";

Sorry for the delay, I reverted it.

I still think the whole coercion creates more confusion with users that are probably going to use other env variables this way to only to realize that they won't be coerced.
