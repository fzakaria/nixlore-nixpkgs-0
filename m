From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3arena: flag broken with a friendly message when pak0.pk3 is unavailable
Date: Tue, 16 Jun 2026 22:05:16 +0000
Message-ID: <532468.rc3424312151@nixpkgs.nixlore.dev>
In-Reply-To: <532468.patch.d0d0d13b648c@nixpkgs.nixlore.dev>
References: <532468@nixpkgs.nixlore.dev> <532468.patch.d0d0d13b648c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532468#discussion_r3424312151
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/content/arena.nix b/pkgs/games/quake3/content/arena.nix
> @@ -60,6 +41,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # tryEval guards against restrictive configs: reading the unfree src's store
> +    # path throws an "unfree license" error under e.g. Hydra's tarball job,
> +    # which would otherwise abort meta evaluation. Context is discarded so the
> +    # probe never realises the file; the only catchable error is that guard, in
> +    # which case we simply treat the data as unavailable.
> +    problems =
> +      let
> +        probe = builtins.tryEval (

I'd rather use something based on `config.allowUnfree` and/or `meta.available`, as `tryEval` should be considered a last resort.

E.g. we could take `config` via callPackage-args then read `config.allowUnfree`.

Not blocking if this is the only option, but I consider it a last resort.
