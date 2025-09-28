From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim-slides: presentation not working
Date: Sun, 28 Sep 2025 09:11:53 +0000
Message-ID: <440756.c3342646297@nixpkgs.nixlore.dev>
In-Reply-To: <440756@nixpkgs.nixlore.dev>
References: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756#issuecomment-3342646297
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered another issue related to the Qt presentation window.

While I am able to run the presentation using this shell (running on `nixos-unstable`):
```
$ nix-shell -p qt6.full manim-slides
```
It still fails when I use this shell:
```
$ nix-shell -p qt6.full python313Packages.manim-slides
```
with the following error:
```
Traceback (most recent call last):
  File "/nix/store/pzckaf9dxd0w1i99s80p8k0wlw9ddlf8-python3.13-manim-slides-5.5.2/bin/.manim-slides-wrapped", line 6, in <module>
    from manim_slides.__main__ import cli
  File "/nix/store/pzckaf9dxd0w1i99s80p8k0wlw9ddlf8-python3.13-manim-slides-5.5.2/lib/python3.13/site-packages/manim_slides/__main__.py", line 9, in <module>
    from .convert import convert
  File "/nix/store/pzckaf9dxd0w1i99s80p8k0wlw9ddlf8-python3.13-manim-slides-5.5.2/lib/python3.13/site-packages/manim_slides/convert.py", line 17, in <module>
    import av
ModuleNotFoundError: No module named 'av'
```
Going further, when I use the following `shell.nix`:
```
# This defines a development environment.
# NOTE: We do not pin a particular nixpkgs, so the outcome depends on the environment.

let
  pkgs = import <nixpkgs> {};
  python = pkgs.python313;
  pythonPackages = pkgs.python313Packages;
in

with pkgs;

mkShell {
  name = "pip-env";
  buildInputs = with pythonPackages; [
    # Python requirements (enough to get a virtualenv going).
    pytest
    setuptools
    wheel
    venvShellHook

    # Dependencies
    qt6.full

    # Manim packages
    (manim.override { texliveInfraOnly = texliveFull; })
    manim-slides
  ];
  venvDir = "venv313";
  src = null;
  postVenv = ''
    unset SOURCE_DATE_EPOCH
    ./scripts/install_local_packages.sh
  '';
  postShellHook = ''
    # Allow the use of wheels.
    unset SOURCE_DATE_EPOCH
    PYTHONPATH=$PWD/$venvDir/${python.sitePackages}:$PYTHONPATH
  '';
}
```
which opens a Python virtual environment, then I get even another error:
```
Traceback (most recent call last):
  File "/nix/store/pzckaf9dxd0w1i99s80p8k0wlw9ddlf8-python3.13-manim-slides-5.5.2/bin/.manim-slides-wrapped", line 9, in <module>
    sys.exit(cli())
             ~~~^^
  File "/nix/store/blgjyz871q0dibbawn9c0dmgn812d62s-python3.13-click-8.1.8/lib/python3.13/site-packages/click/core.py", line 1161, in __call__
    return self.main(*args, **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/blgjyz871q0dibbawn9c0dmgn812d62s-python3.13-click-8.1.8/lib/python3.13/site-packages/click/core.py", line 1082, in main
    rv = self.invoke(ctx)
  File "/nix/store/blgjyz871q0dibbawn9c0dmgn812d62s-python3.13-click-8.1.8/lib/python3.13/site-packages/click/core.py", line 1697, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/blgjyz871q0dibbawn9c0dmgn812d62s-python3.13-click-8.1.8/lib/python3.13/site-packages/click/core.py", line 1443, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/blgjyz871q0dibbawn9c0dmgn812d62s-python3.13-click-8.1.8/lib/python3.13/site-packages/click/core.py", line 788, in invoke
    return __callback(*args, **kwargs)
  File "/nix/store/pzckaf9dxd0w1i99s80p8k0wlw9ddlf8-python3.13-manim-slides-5.5.2/lib/python3.13/site-packages/manim_slides/present/__init__.py", line 288, in present
    config = Config()
  File "/nix/store/1bz0mpj234bg0fgrm64nqyds6w3x7i72-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/main.py", line 253, in __init__
    validated_self = self.__pydantic_validator__.validate_python(data, self_instance=self)
  File "/nix/store/1bz0mpj234bg0fgrm64nqyds6w3x7i72-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/main.py", line 253, in __init__
    validated_self = self.__pydantic_validator__.validate_python(data, self_instance=self)
  File "/nix/store/pzckaf9dxd0w1i99s80p8k0wlw9ddlf8-python3.13-manim-slides-5.5.2/lib/python3.13/site-packages/manim_slides/config.py", line 81, in <lambda>
    QUIT: Key = Field(default_factory=lambda: Key(ids=[key_id("Q")], name="QUIT"))
                                                       ~~~~~~^^^^^
  File "/nix/store/pzckaf9dxd0w1i99s80p8k0wlw9ddlf8-python3.13-manim-slides-5.5.2/lib/python3.13/site-packages/manim_slides/config.py", line 44, in key_id
    from qtpy.QtCore import Qt
  File "/nix/store/h8lrlrnhy76lbrsyzayvkllkk4r0kckb-python3.13-qtpy-2.4.3/lib/python3.13/site-packages/qtpy/__init__.py", line 293, in <module>
    raise QtBindingsNotFoundError from None
qtpy.QtBindingsNotFoundError: No Qt bindings could be found
```
Is this feedback of any use? It seems this package has very different behavior, depending on how it is used:
1. When installed as a system-wide package in NixOS using `environment.systemPackages`
2. There is a difference on `nix-shell` between `manim-slides` and `python313Packages.manim-slides` with `qt6.full` in scope
3. Whenever used within a Python virtual environment (venv) again with `qt6.full` in scope

Is this by-design or unintentional? Maybe I misunderstood, but was Nix not supposed to solve this issue, to make it easier to reproduce behavior instead of having different behavior in different environments?
