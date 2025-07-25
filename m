From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Fri, 25 Jul 2025 21:48:49 +0000
Message-ID: <428430.rc2232067852@nixpkgs.nixlore.dev>
In-Reply-To: <428430.rc2232065533@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev> <428430.rc2232065533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#discussion_r2232067852
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -135,10 +135,10 @@ rec {
>            else
>              (mkDerivationSuper args).overrideAttrs (
>                args:
> -              if args ? env.NIX_CFLAGS_LINK then
> +              if (args.__structuredAttrs or false) || (args ? env.NIX_CFLAGS_LINK) then

But it's fine if we're just quickfixing a regression and trying to avoid a mass rebuild, don't worry about this if that's the case, we can iterate on it in staging then.
