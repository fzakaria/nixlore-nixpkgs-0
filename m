From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 23 Oct 2025 15:14:37 +0000
Message-ID: <444225.rc2455556085@nixpkgs.nixlore.dev>
In-Reply-To: <444225.rc2438021555@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev> <444225.rc2438021555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#discussion_r2455556085
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -2,58 +2,101 @@
> [...]
> +  };
> 
> -  dependencies = [
> -    numpy
> -    pandas
> +  cmakeFlags = [
> +    (lib.cmakeFeature "OVERRIDE_GIT_DESCRIBE" "v${version}-0-g${duckdb.rev}")
>    ];

4006d2988c95c79f0246bbb6a72b04897a727765
