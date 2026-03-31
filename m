From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.freud: cleanup, fix
Date: Tue, 31 Mar 2026 07:59:46 +0000
Message-ID: <504816.rc3014185072@nixpkgs.nixlore.dev>
In-Reply-To: <504816.rc3014118753@nixpkgs.nixlore.dev>
References: <504816@nixpkgs.nixlore.dev> <504816.rc3014118753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504816#discussion_r3014185072
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
> @@ -65,37 +63,42 @@ buildPythonPackage rec {
> [...]
>    nativeCheckInputs = [
> -    pytestCheckHook
>      gsd
>      matplotlib
> +    pytestCheckHook
>      sympy
>    ];
> -  # On top of cd $out due to https://github.com/NixOS/nixpkgs/issues/255262 ,

> Because removing the source module files is enough to avoid python from importing them instead of `$out`. Usually, we don't bother leaving a comment, but that's up for debate.

I understand why we need to do that - I opened #255262 . This is an alternative and legitimate solution to `cd $out` which I respect. Still though, it is a bit weird if you don't understand #255262, and this issue is not very consistent with all cython modules, so I think a comment is nice.
