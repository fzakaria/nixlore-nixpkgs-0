From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Mon, 13 Apr 2026 20:44:15 +0000
Message-ID: <509615.rc3075708310@nixpkgs.nixlore.dev>
In-Reply-To: <509615.patch.5b78f8515484@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.patch.5b78f8515484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3075708310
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

```suggestion
          ruff check --select ALL testScriptWithTypes
```

Ruff only runs a subset of its checks by default. Should we enable them all?

These are the groups:
* flakes (these are enabled by default, I'd keep them)
* pycodestyle (enabled by default, but these are about styling, so in this use case when we use ty to detect broken code so we can fail before spending time on building test VMs, I would skip them)
* isort (probably we don't care about it?)
* pyupgrade (meh?)
* bugbear (these are usefull)
* bandit ("security checks" we can probably skip
