From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sigtools: disable failing test
Date: Wed, 04 Mar 2026 21:58:51 +0000
Message-ID: <496247.rc2886354784@nixpkgs.nixlore.dev>
In-Reply-To: <496247.patch.44a11044e48b@nixpkgs.nixlore.dev>
References: <496247@nixpkgs.nixlore.dev> <496247.patch.44a11044e48b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496247#discussion_r2886354784
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sigtools/default.nix b/pkgs/development/python-modules/sigtools/default.nix
> @@ -31,6 +33,12 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  unittestFlags = lib.optionals (pythonAtLeast "3.14") [
> +    "-s sigtools/tests"
> +    # python314 only: NameError: name 'o' is not defined
> +    "-k [!RoundTripTests.test_locals]"
> +  ];
> +

Have you tried using `pytestCheckHook`? Most often, it works even if the tests are supposed to be run with `unittest`.
