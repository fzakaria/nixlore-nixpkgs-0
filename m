From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Mon, 27 Apr 2026 05:18:46 +0000
Message-ID: <509615.rc3145018668@nixpkgs.nixlore.dev>
In-Reply-To: <509615.rc3142018830@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.rc3142018830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3145018668
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -69,43 +74,36 @@ let
> [...]
>            echo "Running type check (enable/disable: config.skipTypeCheck)"
>            echo "See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck"
>  
> -          mypy  --no-implicit-optional \
> -                --pretty \
> -                --no-color-output \
> -                testScriptWithTypes
> +          ty check --error-on-warning testScriptWithTypes

i did not consider deprecations when following the suggestion to add errors on warnings. maybe we can find a way in another PR to error on all warnings but deprecations.
