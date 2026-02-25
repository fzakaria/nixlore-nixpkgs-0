From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plotly: fix build with pytest 9 and numpy 2.4
Date: Wed, 25 Feb 2026 21:16:33 +0000
Message-ID: <493409.rc2855545440@nixpkgs.nixlore.dev>
In-Reply-To: <493409.patch.17f772d62c58@nixpkgs.nixlore.dev>
References: <493409@nixpkgs.nixlore.dev> <493409.patch.17f772d62c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493409#discussion_r2855545440
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -48,10 +48,28 @@ buildPythonPackage rec {
> [...]
> +
> +    # `pytest_ignore_collect` takes only `collection_path` starting with
> +    # pytest 9. Most of the paths referenced in `plotly/conftest.py`
> +    # don't exist anymore and wouldn't be collected anyway, so we can just
> +    # remove the file.
> +    # https://docs.pytest.org/en/latest/deprecations.html#py-path-local-arguments-for-hooks-replaced-with-pathlib-path
> +    # Upstream PR: https://github.com/plotly/plotly.py/pull/5521
> +    rm plotly/conftest.py

Assuming it's possible to disable the tests by just ignoring the test file rather than patching, that would be preferred. If it's not, LGTM.
