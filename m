From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tracing: init at 0.1.3
Date: Tue, 10 Feb 2026 08:35:39 +0000
Message-ID: <488387.rc2786553675@nixpkgs.nixlore.dev>
In-Reply-To: <488387.rc2781266365@nixpkgs.nixlore.dev>
References: <488387@nixpkgs.nixlore.dev> <488387.rc2781266365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488387#discussion_r2786553675
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_tracing.nix b/pkgs/servers/sql/postgresql/ext/pg_tracing.nix
> @@ -0,0 +1,30 @@
> [...]
> +  postgresql,
> +  postgresqlBuildExtension,
> +  curl,
> +}:
> +
> +postgresqlBuildExtension (finalAttrs: {
> +  pname = "pg_tracing";
> +  version = "0.1.13";

> BTW how come I built it successfully with `nix-build -A postgresqlPackages.pg_tracing`

That's because you have the fixed output derivation for the source stored locally after the first successful build - and now it will keep using that based on the hash, no matter how you change the version number (as long as you don't change the hash).

I assume that either upstream actually had that 0.1.13 tag for a little while and changed it to 0.1.3 after you created the PR - or that you had 0.1.3 initially, then accidentally changed it to 0.1.13 after you had the FOD created already.
