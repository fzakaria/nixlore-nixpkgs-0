From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: fix malformed env vars
Date: Tue, 11 Nov 2025 23:02:17 +0000
Message-ID: <460609.rc2516094311@nixpkgs.nixlore.dev>
In-Reply-To: <460609.rc2514375625@nixpkgs.nixlore.dev>
References: <460609@nixpkgs.nixlore.dev> <460609.rc2514375625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460609#discussion_r2516094311
X-GitHub-Login: gepbird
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

I don't think that's correct: we are saying that the options require a boolean value but as a default we are giving it a string?

I think in "Nix land" we should stick to the logical values, if it's a "yes/no" value, we should use a `bool`, if it's text, we should use a `str`. When it gets rendered into environment variables or "leave Nix land", we need to get a `str`.

Also this change was suggested by @dotlambda in https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2406875368, maybe they have some opinion about it.
