From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aliases: adjust warnings
Date: Thu, 30 Oct 2025 17:58:59 +0000
Message-ID: <456527.rc2479026881@nixpkgs.nixlore.dev>
In-Reply-To: <456527.rc2478979686@nixpkgs.nixlore.dev>
References: <456527@nixpkgs.nixlore.dev> <456527.rc2478979686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456527#discussion_r2479026881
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

> `builtins.mapAttrs (name: _: self.packages.${final.system}.${name}) pseudoPkgs;`

The current solution would only work with `.${toString final.system}`, I think. Ofc, that's pointless, because we want to show the warning to a mysterious error, for which the user needs to fix it first to see the warning.
