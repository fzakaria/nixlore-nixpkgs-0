From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bimmer-connected: mark as broken; disable failing test
Date: Wed, 21 Jan 2026 17:04:07 +0000
Message-ID: <482294.rc2713517366@nixpkgs.nixlore.dev>
In-Reply-To: <482294.patch.4038c0b331a3@nixpkgs.nixlore.dev>
References: <482294@nixpkgs.nixlore.dev> <482294.patch.4038c0b331a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482294#discussion_r2713517366
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bimmer-connected/default.nix b/pkgs/development/python-modules/bimmer-connected/default.nix
> @@ -57,6 +58,10 @@ buildPythonPackage rec {
>    ]
>    ++ lib.concatAttrValues optional-dependencies;
>  
> +  disabledTestPaths = lib.optionals (pythonAtLeast "3.14") [
> +    "bimmer_connected/tests/test_cli.py"
> +  ];

```suggestion
```
No need for that since we're marking it broken anyway.
