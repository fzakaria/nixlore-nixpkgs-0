From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql18Packages: fix build or mark as broken
Date: Fri, 08 Aug 2025 07:48:42 +0000
Message-ID: <429371.rc2262201124@nixpkgs.nixlore.dev>
In-Reply-To: <429371.patch.108733a2a258@nixpkgs.nixlore.dev>
References: <429371@nixpkgs.nixlore.dev> <429371.patch.108733a2a258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429371#discussion_r2262201124
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
> @@ -66,7 +66,12 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
>      # https://www.citusdata.com/updates/v12-0/#deprecated_features
> -    broken = lib.versionOlder postgresql.version "15";
> +    broken =
> +      lib.versionOlder postgresql.version "15"
> +      ||
> +        # PostgreSQL 18 support issue upstream: https://github.com/citusdata/citus/issues/7978
> +        # Check after next package update.
> +        (lib.versionAtLeast postgresql.version "18" && finalAttrs.version == "13.0.3");

I know you copied this pattern from existing postgresql packages - I wrote these.

Meanwhile I have found a problem with this approach, though: When the version is bumped, this will not throw. This will silently mark the package as not broken, which is great to have it tested - but often enough this will make us forget about the broken conditional even be in place, and we won't remove it.

I think a pattern like this might be better:

```suggestion
    broken =
      lib.versionOlder postgresql.version "15"
      ||
        # PostgreSQL 18 support issue upstream: https://github.com/citusdata/citus/issues/7978
        # Check after next package update.
        (lib.warnIf (finalAttrs != "13.0.3") "Is postgresql18Packages.citus still broken?" (versionAtLeast postgresql.version "18");
```

This pattern will:
- Allow building with nixpkgs-review for r-ryantm without error, thus the PR will still be opened.
- Cause CI's Eval to fail, because warnings are not allowed.
- Require us to update the hardcoded version number on a bump, no matter whether the next version supports PG 18 or not. This is a good thing to not have it get out of sync.

WDYT?
