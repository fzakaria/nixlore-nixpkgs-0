From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Tue, 14 Apr 2026 12:54:23 +0000
Message-ID: <509615.rc3079573875@nixpkgs.nixlore.dev>
In-Reply-To: <509615.rc3075708310@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.rc3075708310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3079573875
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -75,40 +84,33 @@ let
> [...]
>  
> -          PYFLAKES_BUILTINS="$(
> -            echo -n ${
> -              lib.escapeShellArg (lib.concatStringsSep "," (pythonizedVmNames ++ pythonizedContainerNames))
> -            },
> -            cat ${lib.escapeShellArg "driver-symbols"}
> -          )" ${hostPkgs.python3Packages.pyflakes}/bin/pyflakes $out/test-script
> +          ruff check testScriptWithTypes

To clarify, I think we should disable `pycodestyle` and only keep `flakes`. We use this step in order to find syntax/logical errors in the test script to save CPU time building test VMS. Styling (which `pycodestyle` is) won't help discover these.
