From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sun, 17 Aug 2025 10:03:04 +0000
Message-ID: <432957.rc2280814018@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2280579728@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2280579728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2280814018
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -13,114 +13,142 @@ let
> [...]
> -          nativeBuildInputs
> -          buildInputs
>            ;
>          pkgs = builtins.toJSON chosenOutputs;
> -        extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);
> -        preferLocalBuild = true;
> -        allowSubstitutes = false;
> +        extraPathsFrom = lib.optional finalAttrs.includeClosures (writeClosure pathsForClosure);

Should it be a list? Doesn't look like it, if it's always a singleton and treated as string in the builder. Thus I think `lib.optionalString` is the right choice.
