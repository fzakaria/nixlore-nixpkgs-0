From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosql: fix darwin build
Date: Tue, 13 Jan 2026 13:49:25 +0000
Message-ID: <479669.rc2686513795@nixpkgs.nixlore.dev>
In-Reply-To: <479669.patch.015415c9ea2e@nixpkgs.nixlore.dev>
References: <479669@nixpkgs.nixlore.dev> <479669.patch.015415c9ea2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479669#discussion_r2686513795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
> @@ -50,6 +51,14 @@ buildPythonPackage rec {
> [...]
>  
> +  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Tests that require port binding fail in darwin sandbox
> +    # port_for.exceptions.PortForException: Can't select a port
> +    "tests/test_pg8000.py"
> +    "tests/test_apsycopg3.py"
> +    "tests/test_psycopg3.py"
> +  ];

Did you try __darwinAllowLocalNetworking = true; ?
