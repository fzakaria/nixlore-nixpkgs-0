From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.locust-cloud: 1.27.0 -> 1.27.2
Date: Wed, 08 Oct 2025 18:29:03 +0000
Message-ID: <448754.rc2414694539@nixpkgs.nixlore.dev>
In-Reply-To: <448754.rc2404765081@nixpkgs.nixlore.dev>
References: <448754@nixpkgs.nixlore.dev> <448754.rc2404765081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448754#discussion_r2414694539
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locust-cloud/default.nix b/pkgs/development/python-modules/locust-cloud/default.nix
> @@ -40,9 +44,37 @@ buildPythonPackage rec {
> [...]
> +    export LOCUSTCLOUD_PASSWORD=dummy
> +  '';
> +
> +  disabledTests = [
> +    # AssertionError
> +    "test_recursive_imports"
> +    "test_from_import_file"
> +  ];

On Python 3.13

```bash
[...]
tests/args_test.py .......                                               [ 50%]
tests/import_finder_test.py ...F...                                      [100%]

=================================== FAILURES ===================================
_______________________________ test_all_imports _______________________________

    def test_all_imports():
        with temporary_file(
            textwrap.dedent(
                """
                    def foo():
                        return "bar"
                """
            )
        ) as to_import:
            with temporary_file(
                textwrap.dedent(
                    f"""
                        import requests                 # should be ignored
                        import os                       # should be ignored
                        import {import_name(to_import)} # should be included
                    """
                )
            ) as f:
>               assert get_imported_files(Path(f)) == {Path(to_import).relative_to(Path.cwd())}
E               AssertionError: assert set() == {PosixPath('tmpgcnzcpx0.py')}
E                 
E                 Extra items in the right set:
E                 PosixPath('tmpgcnzcpx0.py')
E                 Use -v to get more diff

tests/import_finder_test.py:72: AssertionError
[...]
``
