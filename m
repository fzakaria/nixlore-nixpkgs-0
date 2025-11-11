From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: fix malformed env vars
Date: Tue, 11 Nov 2025 22:20:21 +0000
Message-ID: <460609.rc2515995169@nixpkgs.nixlore.dev>
In-Reply-To: <460609.rc2514375625@nixpkgs.nixlore.dev>
References: <460609@nixpkgs.nixlore.dev> <460609.rc2514375625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460609#discussion_r2515995169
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

Okay, I applied your suggestion. I decided to keep the default as strings to lower the chance to confuse people over whether other env variables are also going to be coerced to strings or not. What do you think ?
