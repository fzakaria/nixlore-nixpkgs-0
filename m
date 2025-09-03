From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Wed, 03 Sep 2025 16:21:59 +0000
Message-ID: <436566.rc2319486471@nixpkgs.nixlore.dev>
In-Reply-To: <436566.patch.01bae6cffe40@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev> <436566.patch.01bae6cffe40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566#discussion_r2319486471
X-GitHub-Login: wolfgangwalther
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

Wait, what - do I read this correctly, that `documentdb_distributed` is actually the same thing as `documentdb`, just with an added passthru test?

Why not add another passthru test to `documentdb` itself, one that tests with citus, too?

```
passthru.tests = {
  extension = ...;
  distributed = ...;
}
```

Maybe the tests are even similar enough that they can share the whole code, just with an argument that adds a few lines for citus? I didn't read through all of it.
