From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_19: 19beta3 -> 19beta4
Date: Sun, 27 Sep 2026 12:18:32 +0000
Message-ID: <566393.rc4115307784@nixpkgs.nixlore.dev>
In-Reply-To: <566393.r5330257317@nixpkgs.nixlore.dev>
References: <566393@nixpkgs.nixlore.dev> <566393.r5330257317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566393#discussion_r4115307784
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgactive.nix b/pkgs/servers/sql/postgresql/ext/pgactive.nix
> @@ -45,6 +45,9 @@ postgresqlBuildExtension (finalAttrs: {
>    };
>  
>    meta = {
> +    broken = lib.warnIf (
> +      finalAttrs.version != "2.1.9"
> +    ) "Is postgresql19Packages.pgactive still broken?" (lib.versionAtLeast postgresql.version "19");
>      description = "Active-active Replication Extension for PostgreSQL";

This is a bit of an impractical change, because:
- it means that eval will be broken on every r-ryantm PR due to the warning
- which in turn means the codeowners are not pinged by CI
- which means the only maintainer needs to fix the PR first, before code owners will be requested for review
- but they can't, because they are not a committer.

In general, we're not adding the broken flag for the currently latest beta version - because this is very likely to change in a short while anyway. So this is just a matter of time, the build will eventually succeed. It's easier to track progress of PG19 support by looking at the nixpkgs-review result across PG19 beta updates, than trying to do it manually.

Once PG19 is released for certain and support has not been added upstream for a while, we can mark it as broken, but not now.
