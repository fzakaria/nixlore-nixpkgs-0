From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Sat, 30 Aug 2025 19:47:27 +0000
Message-ID: <436566.rc2312080282@nixpkgs.nixlore.dev>
In-Reply-To: <436566.patch.71e842ab8a51@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev> <436566.patch.71e842ab8a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566#discussion_r2312080282
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -638,12 +638,51 @@ let
> [...]
>            name = "${postgresql.pname}-and-plugins-${postgresql.version}";
> -          paths = installedExtensions ++ [
> +          paths = installedExtensionsWithDependencies ++ [
>              # consider keeping in-sync with `postBuild` below
> +            # TODO: remove trace (commented for easy testing), uncomment to see installedExtensionsWithDependencies
> +            # (builtins.trace (builtins.toString (
> +            #   map (p: p.pname) installedExtensionsWithDependencies
> +            # )) postgresql)

This comment indicates that it's not easy to get this right immediately. Maybe we should add a test somewhere? Maybe in `test.postgresql` or so.
