From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: move NIX_CFLAGS_LINK into env by default for makeStaticBinaries
Date: Thu, 12 Mar 2026 16:09:16 +0000
Message-ID: <498046.rc2925750948@nixpkgs.nixlore.dev>
In-Reply-To: <498046.rc2920942532@nixpkgs.nixlore.dev>
References: <498046@nixpkgs.nixlore.dev> <498046.rc2920942532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498046#discussion_r2925750948
X-GitHub-Login: SFrijters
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

Added `pname` and `version` if available.
