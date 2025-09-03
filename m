From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Wed, 03 Sep 2025 17:24:04 +0000
Message-ID: <436566.rc2319687651@nixpkgs.nixlore.dev>
In-Reply-To: <436566.rc2319486471@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev> <436566.rc2319486471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566#discussion_r2319687651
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

Ah, the difference was likely on visible while the dependency stuff was still part of the PR, I see.

I see the difference now: The `documentdb` *package* provides two *extensions*: `documentdb` and `documentdb_distributed`. Making `citus` a required dependency for the whole package would be bad.

For some in-core extensions, like `plpython3`, `plperl` etc. we have done it like this:
- The extensions are split into separate outputs in the main derivation, so that they are not accessible by default.
- There are separate extensions defined for each of these, which link these outputs into their main output and provide the necessary meta data / dependencies etc.

I think that could potentially work here, too.

Alternatively, and probably much simpler: We define citus as an "optional" dependency, that the user needs to provide themselves. If they want to use `documentdb_distributed`, they need to provide `citus` at the same time. I think we should actually do it this way, that's reasonable enough. And we have enough business to do with the required dependencies already.
