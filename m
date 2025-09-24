From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim-slides: presentation not working
Date: Wed, 24 Sep 2025 14:30:36 +0000
Message-ID: <440756.c3328836279@nixpkgs.nixlore.dev>
In-Reply-To: <440756@nixpkgs.nixlore.dev>
References: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756#issuecomment-3328836279
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I waited for it to land in `nixos-unstable` and was able to install the package. However, it seems basic functionality is not working?

Consider the "Basic Example" from the repository (https://www.manim.community/plugin/manim-slides/).

I first open a nix-shell:
`nix-shell -p manim-slides`
Then I put the example in `example.py` as indicated, and run:
`manim example.py BasicExample`

However, this gives back the error:
```
Manim Community v0.19.0

Traceback (most recent call last):
  File "/nix/store/9rnkvz0cbfx1vapinxsx1lb7xhzqjx4v-python3.13-manim-0.19.0/bin/.manim-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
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
  File "/nix/store/9rnkvz0cbfx1vapinxsx1lb7xhzqjx4v-python3.13-manim-0.19.0/lib/python3.13/site-packages/manim/cli/render/commands.py", line 121, in render
    for SceneClass in scene_classes_from_file(file):
                      ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/9rnkvz0cbfx1vapinxsx1lb7xhzqjx4v-python3.13-manim-0.19.0/lib/python3.13/site-packages/manim/utils/module_ops.py", line 167, in scene_classes_from_file
    module = get_module(file_path)
  File "/nix/store/9rnkvz0cbfx1vapinxsx1lb7xhzqjx4v-python3.13-manim-0.19.0/lib/python3.13/site-packages/manim/utils/module_ops.py", line 67, in get_module
    spec.loader.exec_module(module)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/home/hansdieter/Documents/Manim/my-project/example.py", line 3, in <module>
    from manim_slides import Slide
ModuleNotFoundError: No module named 'manim_slides'
```
Trying with `manim-slides render` instead:
```
$ manim-slides render example.py BasicScene
/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13: No module named manim
```
Surely, present does not work since neither command actually rendered the required animations:
```
$ manim-slides present BasicScene
Usage: manim-slides present [OPTIONS] [SCENES]...

Error: Invalid value for '--folder': Directory 'slides' does not exist. Did you render the animations first?
```
Note that I have the following versions:
```
$ manim --version
Manim Community v0.19.0
$ manim-slides --version
manim-slides, version 5.5.2
$ nixos-version
25.11pre864611.554be6495561 (Xantusia)
```
Could it be the case that there are tests lacking from the packaging, which would've spotted these dependency issues and non-working basic examples? Not yet being very skilled at hacking together Nix expressions, any suggestions where I should look to contribute such tests?
