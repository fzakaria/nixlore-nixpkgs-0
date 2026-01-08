From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pybind11: fix cross-compilation when CPU bit depth differs
Date: Thu, 08 Jan 2026 07:28:22 +0000
Message-ID: <477981.rc2671199522@nixpkgs.nixlore.dev>
In-Reply-To: <477981.patch.e21b41e36e77@nixpkgs.nixlore.dev>
References: <477981@nixpkgs.nixlore.dev> <477981.patch.e21b41e36e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477981#discussion_r2671199522
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -65,13 +66,11 @@ buildPythonPackage rec {
> [...]
> -    # is another confirmation that everything is OK.
> -    (lib.cmakeBool "BUILD_TESTING" true)
> +    (lib.cmakeBool "BUILD_TESTING" buildTests)
>  
>      # Override the `PYBIND11_NOPYTHON = true` in `pyproject.toml`. This
>      # is required to build the tests.
> -    (lib.cmakeBool "PYBIND11_NOPYTHON" false)
> +    (lib.cmakeBool "PYBIND11_NOPYTHON" (buildTests == false))

optional

```suggestion
    (lib.cmakeBool "PYBIND11_NOPYTHON" !buildTests )
```
