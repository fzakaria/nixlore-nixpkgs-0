From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aliases: adjust warnings
Date: Thu, 30 Oct 2025 18:00:58 +0000
Message-ID: <456527.rc2479031398@nixpkgs.nixlore.dev>
In-Reply-To: <456527.rc2478989242@nixpkgs.nixlore.dev>
References: <456527@nixpkgs.nixlore.dev> <456527.rc2478989242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456527#discussion_r2479031398
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -231,17 +231,34 @@ let
> [...]
> +      arg: lib.warn msg (v arg)
> +    else if lib.isList v then
> +      map (lib.warn msg) v
> +    else if lib.isString v then
> +      # Unlike the other cases, this changes the type of the value and
> +      # is therefore a breaking change for some code, but it’s the best
> +      # we can do.
> +      { __toString = lib.warn msg (lib.const v); }

I think that would be the same as just putting the warning directly onto the string.
