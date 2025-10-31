From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: expose callPackage
Date: Fri, 31 Oct 2025 09:40:45 +0000
Message-ID: <457116.rc2480749757@nixpkgs.nixlore.dev>
In-Reply-To: <457116.patch.30ba7d34a2c3@nixpkgs.nixlore.dev>
References: <457116@nixpkgs.nixlore.dev> <457116.patch.30ba7d34a2c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457116#discussion_r2480749757
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -354,6 +354,59 @@ self: super: {
> [...]
>  ```
>  
> +You can add a custom postgresql extension to an environment by calling `postgresqlPackages.callPackage` on the derivation.
> +In addition to the correct postgresql package, `callPackage` will provide additional functions to build those extensions:
> +
> +- `postgresqlBuildExtension`, extending `mkDerivation` for C and sql extensions
> +- `buildPgrxExtension`, extending `mkDerivation`q for pgrx (rust) extensions
> +- `postgresqlTestExtension`, an helper to test these extensions on a postgresql instance.

```suggestion
You can add a custom PostgreSQL extension to an environment by calling `postgresqlPackages.callPackage` on the derivation.
In addition to the correct `postgresql` package, `callPackage` will provide additional functions to build those extensions:

- `postgresqlBuildExtension`, extending `mkDerivation` for C and SQL extensions
- `buildPgrxExtension`, extending `mkDerivation` for pgrx (Rust) extensions
- `postgresqlTestExtension`, an helper to test these extensions on a PostgreSQL instance.
```
