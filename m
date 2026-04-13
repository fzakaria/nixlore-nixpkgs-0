From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Mon, 13 Apr 2026 20:31:43 +0000
Message-ID: <509615.rc3075636480@nixpkgs.nixlore.dev>
In-Reply-To: <509615.patch.5b78f8515484@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.patch.5b78f8515484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3075636480
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -75,40 +84,33 @@ let
> [...]
>            echo "Running type check (enable/disable: config.skipTypeCheck)"
>            echo "See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck"
>  
> -          mypy  --no-implicit-optional \
> -                --pretty \
> -                --no-color-output \
> -                testScriptWithTypes
> +          ty check testScriptWithTypes

```suggestion
          ty check --error-on-warning testScriptWithTypes 
```

I always use `--error-on-warning` in my projects so I don't have good intuition on what violations are warnings instead of errors, so this needs to be checked before we use it here.
