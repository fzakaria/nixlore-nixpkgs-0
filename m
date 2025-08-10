From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_18: disable NUMA test-case
Date: Sun, 10 Aug 2025 11:46:19 +0000
Message-ID: <432495.rc2265246115@nixpkgs.nixlore.dev>
In-Reply-To: <432495.patch.a1ab3bdb47f1@nixpkgs.nixlore.dev>
References: <432495@nixpkgs.nixlore.dev> <432495.patch.a1ab3bdb47f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432495#discussion_r2265246115
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -432,6 +425,18 @@ let
> [...]
> +        # the test checks on which NUMA nodes the allocated pages are which is >1
> +        # on such hardware. This in turn triggers a safeguard in the view
> +        # which breaks the test.
> +        # Manual tests confirm that the testcase behaves properly outside of the
> +        # Nix sandbox.
> +        rm src/test/regress/{expected/numa.out,sql/numa.sql}
> +        substituteInPlace src/test/regress/parallel_schedule \
> +          --replace-fail numa ""

nit: I don't think we even need to remove the test files - it should be enough to remove from the schedule?

```suggestion
        substituteInPlace src/test/regress/parallel_schedule \
          --replace-fail numa ""
```
