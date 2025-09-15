From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tkinter: fix build for python 3.10 and 3.11, enable tests
Date: Mon, 15 Sep 2025 15:39:10 +0000
Message-ID: <442184.rc2349409652@nixpkgs.nixlore.dev>
In-Reply-To: <442184.patch.69b8cd945c64@nixpkgs.nixlore.dev>
References: <442184@nixpkgs.nixlore.dev> <442184.patch.69b8cd945c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442184#discussion_r2349409652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
> @@ -27,23 +27,28 @@ buildPythonPackage {
> [...]
>        "os.environ.get('TIX_LIBRARY')" \
>        "os.environ.get('TIX_LIBRARY') or '${tclPackages.tix}/lib'"
>    '';
>  
> +  # Adapted from https://github.com/python/cpython/pull/124542
> +  patches = lib.optional (pythonOlder "3.12") ./fix-ttk-notebook-test.patch;
> +
> +  postPatch = ''

```suggestion
  preBuild = ''
```
