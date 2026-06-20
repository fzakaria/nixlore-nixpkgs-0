From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Sat, 20 Jun 2026 21:00:33 +0000
Message-ID: <520174.rc3447498530@nixpkgs.nixlore.dev>
In-Reply-To: <520174.rc3414735476@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev> <520174.rc3414735476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#discussion_r3447498530
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -24,7 +27,33 @@ let
> [...]
>  
> -  abis = mapAttrs (_: abi: removeAttrs abi [ "assertions" ]) lib.systems.parse.abis;
> +  # Copied in from lib.attrsets, but with:
> +  # - the initial isAttrs assertion removed, since this function is only ever
> +  # called with attrsets
> +  # - isAttrs only performed on one side when recursing, since our input data
> +  # will always share a structure
> +  matchAttrs =

Done.
