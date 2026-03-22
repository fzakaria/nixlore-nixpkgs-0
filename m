From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optimum-onnx: undo dependency relaxation
Date: Sun, 22 Mar 2026 09:55:58 +0000
Message-ID: <502151.c4105919201@nixpkgs.nixlore.dev>
In-Reply-To: <502151@nixpkgs.nixlore.dev>
References: <502151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502151#issuecomment-4105919201
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually transformers_4 fails build? Also can't find transformers_4 on hydra. @mweinelt
```bash
$ NIXPKGS_ALLOW_BROKEN=1 nix build .#python3Packages.transformers_4 --impure
error: Cannot build '/nix/store/18aaz52vxa0cphjiyqskb3gnglr3ark6-python3.13-transformers-4.57.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/mnr7w88h4vw6xv2d2dbrknb6giy8p68n-python3.13-transformers-4.57.6
         /nix/store/q8b804rafa8cr5c3ngsjx6vmva3qw14d-python3.13-transformers-4.57.6-dist
       Last 25 log lines:
       >   File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/mnr7w88h4vw6xv2d2dbrknb6giy8p68n-python3.13-transformers-4.57.6/lib/python3.13/site-packages/transformers/__init__.py", line 27, in <module>
       >     from . import dependency_versions_check
       >   File "/nix/store/mnr7w88h4vw6xv2d2dbrknb6giy8p68n-python3.13-transformers-4.57.6/lib/python3.13/site-packages/transformers/dependency_versions_check.py", line 57, in <module>
       >     require_version_core(deps[pkg])
       >     ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
       >   File "/nix/store/mnr7w88h4vw6xv2d2dbrknb6giy8p68n-python3.13-transformers-4.57.6/lib/python3.13/site-packages/transformers/utils/versions.py", line 117, in require_version_core
       >     return require_version(requirement, hint)
       >   File "/nix/store/mnr7w88h4vw6xv2d2dbrknb6giy8p68n-python3.13-transformers-4.57.6/lib/python3.13/site-packages/transformers/utils/versions.py", line 111, in require_version
       >     _compare_versions(op, got_ver, want_ver, requirement, pkg, hint)
       >     ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/mnr7w88h4vw6xv2d2dbrknb6giy8p68n-python3.13-transformers-4.57.6/lib/python3.13/site-packages/transformers/utils/versions.py", line 44, in _compare_versions
       >     raise ImportError(
       >         f"{requirement} is required for a normal functioning of this module, but found {pkg}=={got_ver}.{hint}"
       >     )
       > ImportError: huggingface-hub>=0.34.0,<1.0 is required for a normal functioning of this module, but found huggingface-hub==1.5.0.
       > Try: `pip install transformers -U` or `pip install -e '.[dev]'` if you're working with git main
       For full logs, run:
         nix log /nix/store/18aaz52vxa0cphjiyqskb3gnglr3ark6-python3.13-transformers-4.57.6.drv
```
