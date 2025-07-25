From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Fri, 25 Jul 2025 21:46:56 +0000
Message-ID: <428430.rc2232066004@nixpkgs.nixlore.dev>
In-Reply-To: <428430.patch.d0b787a62739@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev> <428430.patch.d0b787a62739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#discussion_r2232066004
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -135,10 +135,10 @@ rec {
> [...]
>                args:
> -              if args ? env.NIX_CFLAGS_LINK then
> +              if (args.__structuredAttrs or false) || (args ? env.NIX_CFLAGS_LINK) then
>                  {
> -                  env = args.env // {
> -                    NIX_CFLAGS_LINK = toString args.env.NIX_CFLAGS_LINK + " -static";
> +                  env = (args.env or { }) // {
> +                    NIX_CFLAGS_LINK = toString ((args.env or args).NIX_CFLAGS_LINK or "") + " -static";

`or args` here, specifically
