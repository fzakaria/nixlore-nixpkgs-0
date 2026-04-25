From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Sat, 25 Apr 2026 13:55:03 +0000
Message-ID: <509615.rc3142029134@nixpkgs.nixlore.dev>
In-Reply-To: <509615.patch.5b78f8515484@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.patch.5b78f8515484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3142029134
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -69,43 +74,36 @@ let
> [...]
> -          )" ${hostPkgs.python3Packages.pyflakes}/bin/pyflakes $out/test-script
> +          # F are the "(py)flakes" checks.
> +          # we can't go with the defaults because these include
> +          # code style/formatting
> +          ruff check --select F testScriptWithTypes
>          ''}
>  
> +        echo -n "$testScript" > testScriptFile

I don't see where this is being used in the builder, can't we remove this now?

AFAIU `test_script` inside the driver configuration is already set elsewhere.
