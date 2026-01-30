From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy3Packages.matplotlib: fix failing dependencies
Date: Fri, 30 Jan 2026 08:58:38 +0000
Message-ID: <481375.rc2745280261@nixpkgs.nixlore.dev>
In-Reply-To: <481375.rc2729677164@nixpkgs.nixlore.dev>
References: <481375@nixpkgs.nixlore.dev> <481375.rc2729677164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481375#discussion_r2745280261
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -93,18 +93,23 @@ buildPythonPackage rec {
> [...]
> -    substituteInPlace src/_c_internal_utils.cpp \
> -      --replace-fail libX11.so.6 ${libX11}/lib/libX11.so.6 \
> -      --replace-fail libwayland-client.so.0 ${wayland}/lib/libwayland-client.so.0
> -  '';
> +  postPatch =
> +    lib.optionalString isPyPy ''
> +      substituteInPlace tools/generate_matplotlibrc.py \
> +        --replace-fail "/usr/bin/env python3" "/usr/bin/env pypy3"

> > `pypy3` doesn't provide a `python3` executable that gets used by `patchShebangs`? Surprising..
>
> Nope, it doesn't 😅
> 
> ```
>  ➜ tree result/bin/
>  bin
> ├──  pypy3 ⇒ pypy3.11
> └──  pypy3.11
> ```

If you are using `pypy3` a lot, and you will encounter more such cases, maybe we should consider making at least `pypy3.pkgs.buildPython{Application,Package}` have a `python3` executable in `$PATH` that will be treated by `patchShebangs` - what you worked around here might need to be worked around in many `pypy3.pkgs`.

In any case, thanks for making our `python-packages/` more `pypy3` compatible :).
