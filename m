From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql19Packages.apache_datasketches: fix build
Date: Fri, 20 Nov 2026 18:58:12 +0000
Message-ID: <590824.rc4646480531@nixpkgs.nixlore.dev>
In-Reply-To: <590824.patch.cba2da9cbb0d@nixpkgs.nixlore.dev>
References: <590824@nixpkgs.nixlore.dev> <590824.patch.cba2da9cbb0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590824#discussion_r4646480531
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
> @@ -42,6 +42,10 @@ postgresqlBuildExtension (finalAttrs: {
>    # fails to build with boost 1.87
>    buildInputs = [ boost186 ];
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (lib.versionAtLeast postgresql.version "19") (toString [

This should be reported upstream and then a code comment with a link to said report should be added here.

Otherwise we will keep this forever, with no path to a fix.
