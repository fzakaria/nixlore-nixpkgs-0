From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Mon, 03 Nov 2025 04:24:00 +0000
Message-ID: <445841.rc2485280555@nixpkgs.nixlore.dev>
In-Reply-To: <445841.rc2485204823@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev> <445841.rc2485204823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#discussion_r2485280555
X-GitHub-Login: VTimofeenko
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

Looks like they didn't work. I rolled back the code from this PR (effectively moving to 3.11 version), re-ran `nixpkgs rev HEAD` and there were 14 failing tests.

Some tests involve testing against a Snowflake instance, so I don't think it's reasonable that they should work in the sandbox.
