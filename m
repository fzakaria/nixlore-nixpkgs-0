From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim-slides: presentation not working
Date: Thu, 25 Sep 2025 11:15:17 +0000
Message-ID: <440756.c3333460092@nixpkgs.nixlore.dev>
In-Reply-To: <440756@nixpkgs.nixlore.dev>
References: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756#issuecomment-3333460092
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that when using NixOS, installing the `manim-slides` or `python313Packages.manim-slides` packages in the `environment.systemPackages` does not yield a working installation. It does work when I open a shell using `nix-shell -p manim-slides` (with in the background `qt6.full` installed in system-wide environment). Weird.

Using `manim` and `manim-slides` gives as error:
```
$ manim-slides render example.py 
/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13: No module named manim
```
Using `python313Packages.manim` and `python313Packages.manim-slides` gives as error:
```
$ manim-slides render example.py 
Traceback (most recent call last):
  File "/nix/store/pzckaf9dxd0w1i99s80p8k0wlw9ddlf8-python3.13-manim-slides-5.5.2/bin/.manim-slides-wrapped", line 6, in <module>
    from manim_slides.__main__ import cli
  File "/nix/store/pzckaf9dxd0w1i99s80p8k0wlw9ddlf8-python3.13-manim-slides-5.5.2/lib/python3.13/site-packages/manim_slides/__main__.py", line 9, in <module>
    from .convert import convert
  File "/nix/store/pzckaf9dxd0w1i99s80p8k0wlw9ddlf8-python3.13-manim-slides-5.5.2/lib/python3.13/site-packages/manim_slides/convert.py", line 17, in <module>
    import av
ModuleNotFoundError: No module named 'av'
```
Seems a bit weird that the behavior of the program when pulled in scope using nix-shell is _different_ than from listing the same package in the systemPackages environment?
