From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: input-remapper
Date: Sat, 11 Jul 2026 16:41:20 +0000
Message-ID: <540703.c4947789158@nixpkgs.nixlore.dev>
In-Reply-To: <540703@nixpkgs.nixlore.dev>
References: <540703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540703#issuecomment-4947789158
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is relevant, this is for sure unrelated with the initial topic of this issue, but there seems to have been changes (in the last few days) regarding Python packages that broke a lot of packages.

I'm getting a lot of failures across a lot of Python packages, for instance:
```
mopidy-soundcloud> Running phase: pythonRemoveBinBytecodePhase
mopidy-soundcloud> Running phase: pythonImportsCheckPhase
mopidy-soundcloud> Executing pythonImportsCheckPhase
mopidy-soundcloud> Check whether the following modules can be imported: mopidy_soundcloud
mopidy-soundcloud> Traceback (most recent call last):
mopidy-soundcloud>   File "<string>", line 1, in <module>
mopidy-soundcloud>     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
mopidy-soundcloud>                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mopidy-soundcloud>   File "<string>", line 1, in <lambda>
mopidy-soundcloud>     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
mopidy-soundcloud>                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
mopidy-soundcloud>   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/importlib/__init__.py", line 88, in import_module
mopidy-soundcloud>     return _bootstrap._gcd_import(name[level:], package, level)
mopidy-soundcloud>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mopidy-soundcloud>   File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
mopidy-soundcloud>   File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
mopidy-soundcloud>   File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
mopidy-soundcloud>   File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
mopidy-soundcloud>   File "<frozen importlib._bootstrap_external>", line 759, in exec_module
mopidy-soundcloud>   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
mopidy-soundcloud>   File "/nix/store/g7zi4vq05q8krdgimps18xsz54p4qq0s-mopidy-soundcloud-3.0.2/lib/python3.14/site-packages/mopidy_soundcloud/__init__.py", line 3, in <module>
mopidy-soundcloud>     import pkg_resources
mopidy-soundcloud> ModuleNotFoundError: No module named 'pkg_resources'
```
