From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3: Move hooks defenitions to python-packages.nix
Date: Sat, 30 May 2026 19:05:39 +0000
Message-ID: <525245.rc3329172521@nixpkgs.nixlore.dev>
In-Reply-To: <525245.rc3323082835@nixpkgs.nixlore.dev>
References: <525245@nixpkgs.nixlore.dev> <525245.rc3323082835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525245#discussion_r3329172521
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
> @@ -11,7 +11,10 @@ makePythonHook {
>    substitutions.sitePackages = python.sitePackages;
>    substitutions.executable = python.interpreter;
>    substitutions.python = python.pythonOnBuildForHost;
> -  substitutions.pythonHost = python;
> +  # TODO(@doronbehar) This should have been python.pythonOnHostForHost - the
> +  # same way it works in ..//lua-5/wrap-lua.nix, but from some reason it
> +  # doesn't work.
> +  substitutions.pythonHost = python.pythonOnTargetForTarget;

OK so I checked in https://github.com/NixOS/nixpkgs/pull/526062 whether the minimal change that only puts `wrapPython` in `python-packages.nix`, causes the same evaluation failures, and it does. I believe after https://github.com/NixOS/nixpkgs/pull/516241 will be merged this PR will introduce no rebuilds.
