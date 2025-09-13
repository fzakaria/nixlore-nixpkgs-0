From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dash: 3.0.4 -> 3.2.0
Date: Sat, 13 Sep 2025 22:51:43 +0000
Message-ID: <442717.rc2346998621@nixpkgs.nixlore.dev>
In-Reply-To: <442717.patch.3e6093d4b29a@nixpkgs.nixlore.dev>
References: <442717@nixpkgs.nixlore.dev> <442717.patch.3e6093d4b29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442717#discussion_r2346998621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -107,20 +109,32 @@ buildPythonPackage rec {
> [...]
> -  ];
> +  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
>  
>    disabledTestPaths = [
>      "tests/unit/test_browser.py"
>      "tests/unit/test_app_runners.py" # Uses selenium
>      "tests/integration"
> +    # dash_test_components is not available

How hard is it to package those from https://github.com/plotly/dash/tree/v3.2.0/%40plotly/dash-test-components?
