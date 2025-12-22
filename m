From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Mon, 22 Dec 2025 13:30:10 +0000
Message-ID: <467286.rc2639888778@nixpkgs.nixlore.dev>
In-Reply-To: <467286.patch.fcdfa7b5d0bc@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev> <467286.patch.fcdfa7b5d0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#discussion_r2639888778
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -70,8 +68,101 @@ let
> [...]
>    extensionNames = map getName cfg.finalPackage.installedExtensions;
>    extensionInstalled = extension: elem extension extensionNames;
> -in
>  
> +  generateClauseSqlStatements =
> +    user:
> +    let
> +      filteredClauses = filterAttrs (name: value: value != null) user.ensureClauses;

This filtering became obsolete now, as we have no reason to expect null values anymore. But it doesn't really matter, since it will still lead to intended behavior.

I am in favor of just leaving it in.
