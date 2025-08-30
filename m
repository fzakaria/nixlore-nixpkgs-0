From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Sat, 30 Aug 2025 19:44:09 +0000
Message-ID: <436566.rc2312079299@nixpkgs.nixlore.dev>
In-Reply-To: <436566.r3171200065@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev> <436566.r3171200065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566#discussion_r2312079299
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix b/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix
> @@ -68,15 +68,18 @@ lib.extendMkDerivation {
> [...]
>        enableUpdateScript ? true,
> +      requiredExtensions ? [],
>        ...
>      }@prevAttrs:
>      {
> +      inherit requiredExtensions;
>        passthru =
>          prevAttrs.passthru or { }

If we put these into `passthru.requires`, then the package won't have to rebuild when we change the dependencies. We only have to symlink things together correctly in `withPackages`. That's much nicer for overriding these dependencies.
