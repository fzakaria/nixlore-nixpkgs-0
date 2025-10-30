From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aliases: adjust warnings
Date: Thu, 30 Oct 2025 18:09:25 +0000
Message-ID: <456527.rc2479053286@nixpkgs.nixlore.dev>
In-Reply-To: <456527.rc2478979686@nixpkgs.nixlore.dev>
References: <456527@nixpkgs.nixlore.dev> <456527.rc2478979686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456527#discussion_r2479053286
X-GitHub-Login: emilazy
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

It's the same logic as `lib.warnOnInstantiate`; for `nix search`/`nix-env` yes. Any warning at the top level of the package set will always show for those, which is why `lib.warnOnInstantiate` was introduced. AIUI Nix decided this was a Nixpkgs bug although I don't see how we can really adequately work around it given the ugliness of these hacks. 

This was the closest solution I could think of to maintain compatibility with existing users in string interpolation etc. without producing a warning on `nix search`.

I'd say the options are

1. Leave as is.
2. Revert (and we'll have to decide between other options for next release).
3. Remove the string case here and accept `nix search` getting noisier for a release until it throws.
4. Turn it directly into a throw, which is more immediately breaking but less likely to result in a confusing error message. (`builtins.tryEval` and Hydra jobs being places where it could get quietly  weird still.)
