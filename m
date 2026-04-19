From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Sun, 19 Apr 2026 11:09:42 +0000
Message-ID: <505221.rc3106724781@nixpkgs.nixlore.dev>
In-Reply-To: <505221.patch.3a3c64ff7b6a@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev> <505221.patch.3a3c64ff7b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#discussion_r3106724781
X-GitHub-Login: sternenseemann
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

These `dontCheck`s etc. can and should live in the top level overlay, not the scope.

The scope should only ”rename” the attributes and add `doDistribute`.
