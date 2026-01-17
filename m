From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: change `format = "pyproject"/"other";` to `pyproject = true/false;`
Date: Sat, 17 Jan 2026 11:07:25 +0000
Message-ID: <479499.c3763079966@nixpkgs.nixlore.dev>
In-Reply-To: <479499@nixpkgs.nixlore.dev>
References: <479499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479499#issuecomment-3763079966
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this caused a minor eval failure on `nix-instantiate -A python3Packages.setuptools-rust.tests.pyo3` in `master`:

```
$ nix-instantiate -A python3Packages.setuptools-rust.tests.pyo3
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/development/python-modules/setuptools-rust/default.nix:61:12:
           60|   passthru.tests = {
           61|     pyo3 = maturin.tests.pyo3.override {
             |            ^
           62|       format = "setuptools";

       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:194:20:
          193|           */
          194|           newArgs: makeOverridable f (overrideWith newArgs)
             |                    ^
          195|         );

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'format'
       at pkgs/by-name/ma/maturin/pyo3-test/default.nix:1:1:
            1| {
             | ^
            2|   lib,
```
