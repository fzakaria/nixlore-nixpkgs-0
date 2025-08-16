From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sat, 16 Aug 2025 20:13:58 +0000
Message-ID: <432957.rc2280579728@nixpkgs.nixlore.dev>
In-Reply-To: <432957.patch.1b0981b3cbf6@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.patch.1b0981b3cbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2280579728
X-GitHub-Login: ShamrockLee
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

I noticed that `extraPathsFrom` is treated as a single file in `buildenv/builder.pl` while it is specified as a singleton here. We should fix such inconsistency.

Should we use `lib.optionalString` instead to make it a string or should we fix the builder to handle it as a list?
