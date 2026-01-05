From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylint: skip failing test on python>=3.14
Date: Mon, 05 Jan 2026 13:26:22 +0000
Message-ID: <476955.rc2661495583@nixpkgs.nixlore.dev>
In-Reply-To: <476955.rc2660930440@nixpkgs.nixlore.dev>
References: <476955@nixpkgs.nixlore.dev> <476955.rc2660930440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476955#discussion_r2661495583
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
> @@ -96,6 +97,10 @@ buildPythonPackage rec {
>      # AssertionError: assert [('specializa..., 'Ancestor')] == [('aggregatio..., 'Ancestor')]
>      "test_functional_relation_extraction"
>    ]
> +  ++ lib.optionals (pythonAtLeast "3.14") [
> +    # ModuleNotFoundError: No module named 'completely_unknown'
> +    "test_do_not_import_files_from_local_directory"

I opened #476953 (targeting `staging`) to bump `pylint`, but `python314Packages.pylint` still fails on this very test. Were you able to build it?
