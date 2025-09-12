From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytest-asyncio: fix python 3.10 build with backported asyncio runner
Date: Fri, 12 Sep 2025 17:37:10 +0000
Message-ID: <441246.rc2345013245@nixpkgs.nixlore.dev>
In-Reply-To: <441246.rc2335141886@nixpkgs.nixlore.dev>
References: <441246@nixpkgs.nixlore.dev> <441246.rc2335141886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441246#discussion_r2345013245
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-asyncio-runner/default.nix b/pkgs/development/python-modules/backports-asyncio-runner/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [
> +    setuptools
> +    hatch-fancy-pypi-readme
> +    hatchling
> +  ];
> +
> +  # Disabling tests due to "ModuleNotFoundError: No module named test.test_asyncio"
> +  doCheck = false;

Actually, it still is. Here's the full text of the error:
```
__________________ ERROR collecting tests/test_tasks_py310.py __________________
ImportError while importing test module '/build/source/tests/test_tasks_py310.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/jsrf4m12li9vkrpnbv895anghh9dpz9h-python3-3.10.18/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_tasks_py310.py:28: in <module>
    from test.test_asyncio import utils as test_utils
E   ModuleNotFoundError: No module named 'test.test_asyncio'
```
Looks like we get this because the nix version of [cpython doesn't keep a lot of stuff related to testing.](https://github.com/NixOS/nixpkgs/blob/835ab4750c7ae629e080d3644dd4758530d1dc81/pkgs/development/interpreters/python/cpython/default.nix#L605) We'll need to add to this list if we want the test to pass:
```patch
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 3e1d6cc63ff1..ddc1be9d2a26 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -629,7 +629,9 @@ stdenv.mkDerivation (finalAttrs: {
         if [[ "$item" != */test_support.py*
            && "$item" != */test/support
            && "$item" != */test/libregrtest
-           && "$item" != */test/regrtest.py* ]]; then
+           && "$item" != */test/regrtest.py*
+           && "$item" != */test/test_asyncio
+           && "$item" != */test/*.pem ]]; then
           rm -rf "$item"
         else
           echo $item
```
Is it worth it to PR this or should we just disable?
