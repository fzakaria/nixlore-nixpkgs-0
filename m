From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Wed, 15 Apr 2026 13:26:10 +0000
Message-ID: <509615.rc3086797085@nixpkgs.nixlore.dev>
In-Reply-To: <509615.rc3075708310@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.rc3075708310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3086797085
X-GitHub-Login: Ma27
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

I wholeheartedly agree. Thinking back to the old days where we had `black` integrated it was quite frustrating when you wanted to iterate on the script and it not only gave you valuable feedback (i.e. syntax error, type mismatch (IIRC??)), but also "reformat this".

If we manage to only have tooling that only checks for correctness of these scripts leaving out all the styling for failing builds, I'd be very happy.

Codesmells/security checks are perhaps OK as long as these are only logged as a warning. It's a bit unfortunate that Nix doesn't have better "this can build, but it's a warning only" for e.g. feedback in a CI system, but I'd rather have low visibility rather than source for frustration on iterating on a test.

That being said, I also think having these as warning might still be valuable (assuming the feedback makes sense in some way for the use-case "test script"), some people (myself included) actually look at these logs, so having some hints in there might be good. And AFAIU we get these for free anyways since it's all builtin to ruff anyways.
