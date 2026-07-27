From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Mon, 27 Jul 2026 20:23:29 +0000
Message-ID: <545869.rc3660642998@nixpkgs.nixlore.dev>
In-Reply-To: <545869.patch.f4a63abfbf46@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev> <545869.patch.f4a63abfbf46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#discussion_r3660642998
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -289,15 +290,26 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +          ];
>      in
>      ''
>        runHook preCheck
>        export PYTHONPATH=$PYTHONPATH:$PWD/out/pyenv/${python3.sitePackages}
>        HOME=$TMP ANKI_TEST_MODE=1 PYTHONPATH=$PYTHONPATH:$PWD/out/pylib \
> -        pytest -p no:cacheprovider pylib/tests -k ${disabledTestsString}
> +        pytest -p no:cacheprovider pylib/tests -k ${disabledTestsString} ${disabledTestPathssString}

Since there's only one path to ignore it seems easier to do
```suggestion
        pytest -p no:cacheprovider pylib/tests -k ${disabledTestsString} --ignore qt/tests/test_installer.py
```
but why not use pytestCheckHook?
