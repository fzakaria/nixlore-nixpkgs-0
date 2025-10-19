From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: _ prefix attribute names that would need quoting
Date: Sun, 19 Oct 2025 08:37:56 +0000
Message-ID: <453366.rc2442990364@nixpkgs.nixlore.dev>
In-Reply-To: <453366.patch.8780e5b41f89@nixpkgs.nixlore.dev>
References: <453366@nixpkgs.nixlore.dev> <453366.patch.8780e5b41f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453366#discussion_r2442990364
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2110,3 +2110,12 @@ builtins.intersectAttrs super {
> [...]
> +// lib.optionalAttrs pkgs.config.allowAliases {
> +  "2captcha" = self._2captcha;
> +  "3d-graphics-example" = self._3d-graphics-examples;
> +  "3dmodels" = self._3dmodels;
> +  "4Blocks" = self._4Blocks;
> +  "assert" = self._assert;
> +  "if" = self._if;
> +}

Personally, I'd be fine without these aliases, too.

We should certainly add warnings (`lib.warnOnInstantiate`, IIRC) and dates (like in `aliases.nix`), to eventually remove them.
