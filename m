From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: deprecate 'mkAliasIfDef'
Date: Fri, 12 Dec 2025 14:19:14 +0000
Message-ID: <470154.rc2614367851@nixpkgs.nixlore.dev>
In-Reply-To: <470154.rc2614319524@nixpkgs.nixlore.dev>
References: <470154@nixpkgs.nixlore.dev> <470154.rc2614319524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470154#discussion_r2614367851
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1540,9 +1541,23 @@ let
> [...]
> +
> +    `option`
> +    :  A module system option to check
> +
> +    `value`
> +    :  Any value to return as a definition if the option is defined
> +  */
> +  whenOptionDefined = option: mkIf (isOption option && option.isDefined);

Yeah, we can also remove it. Had the same thought about silent failure :+1: 
I'll update the PR to remove this entire thing.
