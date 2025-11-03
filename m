From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Mon, 03 Nov 2025 03:01:17 +0000
Message-ID: <445841.rc2485204823@nixpkgs.nixlore.dev>
In-Reply-To: <445841.patch.c0495c9f0c19@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev> <445841.patch.c0495c9f0c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#discussion_r2485204823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -75,11 +75,68 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    "test_source_missing_url"
>    ];
>  
>    disabledTestPaths = [
>      "tests/app/test_version_check.py"
>      "tests/nativeapp/test_sf_sql_facade.py"
> +    # Tests don't work as of v3.12.0
> +    # They either break sandbox or have outdated snapshots

It's not the sandbox that breaks these tests if they worked before.
Do you know which commit broke them? Maybe `git bisect` can help.
