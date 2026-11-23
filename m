From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql19Packages.apache_datasketches: fix build
Date: Mon, 23 Nov 2026 09:04:40 +0000
Message-ID: <590824.rc4663683813@nixpkgs.nixlore.dev>
In-Reply-To: <590824.rc4646480531@nixpkgs.nixlore.dev>
References: <590824@nixpkgs.nixlore.dev> <590824.rc4646480531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590824#discussion_r4663683813
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
> @@ -42,6 +42,10 @@ postgresqlBuildExtension (finalAttrs: {
>    # fails to build with boost 1.87
>    buildInputs = [ boost186 ];
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (lib.versionAtLeast postgresql.version "19") (toString [

I have added a link to https://github.com/apache/datasketches-postgresql/issues/82. Not 100% sure whether it is a Postgres or a datasketches issue, but given that I was able to find a tangentially related issue there, I added a comment outlining the compatibility problem this PR aims to fix.
