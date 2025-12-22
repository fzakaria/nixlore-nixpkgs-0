From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Mon, 22 Dec 2025 19:32:20 +0000
Message-ID: <467286.rc2641007946@nixpkgs.nixlore.dev>
In-Reply-To: <467286.rc2639888778@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev> <467286.rc2639888778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#discussion_r2641007946
X-GitHub-Login: wolfgangwalther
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

I'm in favor of reducing complexity once possible - so let's remove a filtering that we don't need anymore.
