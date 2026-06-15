From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.manuel: migrate to pyproject, enable __structuredAttrs, use finalAttrs, add changelog, enable tests
Date: Mon, 15 Jun 2026 15:18:48 +0000
Message-ID: <530486.rc3414588086@nixpkgs.nixlore.dev>
In-Reply-To: <530486.patch.1ca26aacba7d@nixpkgs.nixlore.dev>
References: <530486@nixpkgs.nixlore.dev> <530486.patch.1ca26aacba7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530486#discussion_r3414588086
X-GitHub-Login: SuperSandro2000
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

Can we use unittestCheckHook instead or even pytestCheckHook?
