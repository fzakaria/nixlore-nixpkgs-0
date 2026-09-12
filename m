From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nc_py_api: init at 0.31.0
Date: Sat, 12 Sep 2026 13:11:35 +0000
Message-ID: <557391.rc3996288850@nixpkgs.nixlore.dev>
In-Reply-To: <557391.rc3995852387@nixpkgs.nixlore.dev>
References: <557391@nixpkgs.nixlore.dev> <557391.rc3995852387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557391#discussion_r3996288850
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nc_py_api/default.nix b/pkgs/development/python-modules/nc_py_api/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  # directory and run only the offline `tests_unit/` subset.
> +  postPatch = ''
> +    rm -rf tests
> +  '';
> +
> +  nativeCheckInputs = [
> +    pytest-asyncio
> +    pytestCheckHook

Not all tests are deleted. disabledTestPaths = [ "tests" ] only skips the tests/ integration tree
