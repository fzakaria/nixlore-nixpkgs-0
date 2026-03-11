From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: move NIX_CFLAGS_LINK into env by default for makeStaticBinaries
Date: Wed, 11 Mar 2026 20:52:49 +0000
Message-ID: <498046.rc2920942532@nixpkgs.nixlore.dev>
In-Reply-To: <498046.patch.71003837ddbc@nixpkgs.nixlore.dev>
References: <498046@nixpkgs.nixlore.dev> <498046.patch.71003837ddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498046#discussion_r2920942532
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -92,16 +92,16 @@ rec {
>              (mkDerivationSuper args).overrideAttrs (
>                args:
>                (
> -                if (args.__structuredAttrs or false) || (args ? env.NIX_CFLAGS_LINK) then
> +                if (args ? NIX_CFLAGS_LINK) then
> +                  lib.warn "NIX_CFLAGS_LINK is an environment variable and should be defined inside `env`" {

maybe include the name of the offending derivation to make the warning actionable?
