From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Wed, 03 Sep 2025 17:01:29 +0000
Message-ID: <436566.rc2319606801@nixpkgs.nixlore.dev>
In-Reply-To: <436566.rc2319486471@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev> <436566.rc2319486471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566#discussion_r2319606801
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/documentdb_distributed.nix b/pkgs/servers/sql/postgresql/ext/documentdb_distributed.nix
> @@ -0,0 +1,146 @@
> [...]
> +  inherit (documentdb) version meta;
> +
> +  buildCommand = ''
> +    ln -s ${documentdb} $out
> +  '';
> +
> +  passthru.tests.extension = postgresqlTestExtension {
> +    inherit (finalAttrs) finalPackage;

The main idea was for when we have `extensions`

Normal documendb doesnt need citus but `_distributed` does.

So if someone does `postgres.withPackages (ps: [ ps.documentdb ])`
We could either give them too many deps, or include citus in case they need it.

An alternative would be to amend their setup so _distributed isnt built in normal `documentdb`, only the `_distributed`
