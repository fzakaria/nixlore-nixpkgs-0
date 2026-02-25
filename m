From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plotly: fix build with pytest 9 and numpy 2.4
Date: Wed, 25 Feb 2026 21:40:56 +0000
Message-ID: <493409.rc2855653345@nixpkgs.nixlore.dev>
In-Reply-To: <493409.rc2855545440@nixpkgs.nixlore.dev>
References: <493409@nixpkgs.nixlore.dev> <493409.rc2855545440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493409#discussion_r2855653345
X-GitHub-Login: thunze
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

`conftest.py` is not a test file. It only does (in this case redundant) setup.

I tried going via `-p no:plotly/conftest.py` (for disabling pytest plugins) but that didn't work. Not sure there's another option.
