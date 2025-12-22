From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Mon, 22 Dec 2025 11:52:55 +0000
Message-ID: <467286.rc2639621333@nixpkgs.nixlore.dev>
In-Reply-To: <467286.patch.fcdfa7b5d0bc@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev> <467286.patch.fcdfa7b5d0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#discussion_r2639621333
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -70,8 +68,103 @@ let
> [...]
>  
> +  generateClauseSqlStatements =
> +    user:
> +    let
> +      filteredClauses = filterAttrs (name: value: value != null) user.ensureClauses;
> +    in
> +    attrValues (
> +      mapAttrs (

we usually do `mapAttrsToList` in such a case fwiw.
