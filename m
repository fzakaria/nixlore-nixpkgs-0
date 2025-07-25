From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Fri, 25 Jul 2025 21:46:36 +0000
Message-ID: <428430.rc2232065533@nixpkgs.nixlore.dev>
In-Reply-To: <428430.patch.d0b787a62739@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev> <428430.patch.d0b787a62739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#discussion_r2232065533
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

looks like there was a pre existing bug here where it didn't deal with putting it not in the env attr but instead in the top level of the args. or is it always in the env attr?

if the former, the thing accessing the top level args is unreachable and should probably be removed.
