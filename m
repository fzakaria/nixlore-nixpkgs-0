From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.manuel: migrate to pyproject, enable __structuredAttrs, use finalAttrs, add changelog, enable tests
Date: Sat, 08 Aug 2026 15:16:59 +0000
Message-ID: <530486.rc3740942598@nixpkgs.nixlore.dev>
In-Reply-To: <530486.rc3414588086@nixpkgs.nixlore.dev>
References: <530486@nixpkgs.nixlore.dev> <530486.rc3414588086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530486#discussion_r3740942598
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manuel/default.nix b/pkgs/development/python-modules/manuel/default.nix
> @@ -22,6 +23,13 @@ buildPythonPackage (finalAttrs: {
>  
>    nativeCheckInputs = [ zope-testing ];
>  
> +  # https://github.com/benji-york/manuel/issues/34#issuecomment-2016443027
> +  checkPhase = ''
> +    ${python.interpreter} -m unittest -vv manuel.tests.test_suite

This is not possible due to `unittestCheckHook` using `discover` which is incompatible with how the test suite is structured. 
On top of that, `pytestCheckHook` would not help, because pytest would not understand how the test_suite is returned from the `test_suite` function, and would count it as the test rather than the test builder
