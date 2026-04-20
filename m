From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Mon, 20 Apr 2026 10:32:21 +0000
Message-ID: <505221.rc3109983563@nixpkgs.nixlore.dev>
In-Reply-To: <505221.rc3106724781@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev> <505221.rc3106724781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#discussion_r3109983563
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3824,3 +3824,37 @@ with haskellLib;
> [...]
>  )
> +
> +# 2026-04-01: IHP packages need hasql >= 1.10 (via hasql-mapping).
> +# dontCheck on scoped deps: tests use testcontainers (Docker) or connect to PostgreSQL at runtime.
> +// (
> +  let
> +    ihpHasqlScope = self: super: {
> +      hasql = haskellLib.dontCheck super.hasql_1_10_3;

Good point, fixed 👍
