From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP][HELP] python3Packages.shazamio: 0.8.1 -> 0.8.1-unstable-2026-08-12; unbreak; python3Packages.dataclass-factory: renamed to adaptix; python3Packages.adaptix: 2.16 -> 3.0.0b12
Date: Sat, 15 Aug 2026 18:50:05 +0000
Message-ID: <551811.c5303717426@nixpkgs.nixlore.dev>
In-Reply-To: <551811@nixpkgs.nixlore.dev>
References: <551811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551811#issuecomment-5303717426
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was almost sure that there were some commits after the release of 0.8.1, but there wasn't so I remove the update commit.

I've tried to fix the other issues.
Firstly, by patching the pyproject.toml which reported an outdated (0.8.0) version of shazamio.
Before :
> Successfully built shazamio-0.8.0-py3-none-any.whl

Now :
> Successfully built shazamio-0.8.1-py3-none-any.whl

Secondly, by ignoring all the problematic pythonRuntimeDepsCheckHook. Thirdly, by renaming the python import dataclass-factory to adaptix. But the change dataclass-factory->adaptix was more than just a rename. The modules and functions also changed giving lots of errors
```
error: Cannot build '/nix/store/icrhr6fnk13m49cqcfpb3b7phhqjn4cf-python3.14-shazamio-0.8.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/x1liyh03csrfpw9pw530kj8mwklzbn87-python3.14-shazamio-0.8.1-dist
         /nix/store/xymllsw7sa0c3ln0d7vqpjfyvg50v3wj-python3.14-shazamio-0.8.1
       Last 25 log lines:
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: shazamio
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<string>", line 1, in <lambda>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 759, in exec_module
       >   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
       >   File "/nix/store/xymllsw7sa0c3ln0d7vqpjfyvg50v3wj-python3.14-shazamio-0.8.1/lib/python3.14/site-packages/shazamio/__init__.py", line 1, in <module>
       >     from .serializers import Serialize
       >   File "/nix/store/xymllsw7sa0c3ln0d7vqpjfyvg50v3wj-python3.14-shazamio-0.8.1/lib/python3.14/site-packages/shazamio/serializers.py", line 4, in <module>
       >     from shazamio.factory_misc import FACTORY_ARTIST
       >   File "/nix/store/xymllsw7sa0c3ln0d7vqpjfyvg50v3wj-python3.14-shazamio-0.8.1/lib/python3.14/site-packages/shazamio/factory_misc.py", line 1, in <module>
       >     from adaptix import Factory
       > ImportError: cannot import name 'Factory' from 'adaptix' (/nix/store/ak6x78zrf7pqiim2l23bvhp5ql7cf4gg-python3.14-adaptix-3.0.0b12/lib/python3.14/site-packages/adaptix/__init__.py)
       For full logs, run:
         nix log /nix/store/icrhr6fnk13m49cqcfpb3b7phhqjn4cf-python3.14-shazamio-0.8.1.drv
```
I think we hit a dead end
* We can't repair shazamio as we need to update dataclass-factory (to adaptix)
* We can't update shazamio to adaptix as it relies on old calls to dataclass-factory

(Even if we fix that shazamio seems to have other dependency problems https://github.com/dpnkrpl/radio-active/issues/152)
@landure I'm sorry, I don't think your update-request will be fullfilled soon. Maybe try to look into [alternatives already packaged for nix](https://search.nixos.org/packages?channel=unstable&query=radio+cli) ?
The only feasable thing would be to open a issue in shazamio notifiying the author of the change in dataclass-factory and waiting for an update.

@S0AndS0 do you have any other idea/possibility to add before I close this PR ?
