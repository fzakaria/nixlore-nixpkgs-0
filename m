From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Wed, 15 Apr 2026 13:34:24 +0000
Message-ID: <509615.rc3086851246@nixpkgs.nixlore.dev>
In-Reply-To: <509615.rc3075708310@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.rc3075708310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3086851246
X-GitHub-Login: tfc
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

I was not aware that code style stuff was part of the defaults.
This makes it a strong point to remove that which i will do.

Removing the error character however is something that i suggest we don't do.
For example, i just lately switched from `nodes.machine` to `containers.machine` in the login test and it didn't even run because it does not make sense to run `screenshot` on a container. I consider this a good characteristic that will save people a lot of annoying wait times for tests that are doomed to fail anyway.
