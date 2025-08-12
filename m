From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 16:04:24 +0000
Message-ID: <431756.rc2270439135@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270439135
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -173,6 +173,83 @@ let
> [...]
> +  defaultHardeningFlags =
> +    (if stdenvHasCC then stdenv.cc else { }).defaultHardeningFlags or
> +    # fallback safe-ish set of flags
> +    (
> +      if isOpenBSD && isStatic then
> +        knownHardeningFlags # Need pie, in fact
> +      else
> +        remove "pie" knownHardeningFlags

This complication dates to this commit by @Ericson2314:

- https://github.com/NixOS/nixpkgs/commit/676df1cf2d5b5

I support moving it to the OpenBSD stdenv (`pkgs/stdenv/openbsd/default.nix`, which currently doesn't exist.)
