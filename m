From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.speechbrain
Date: Wed, 05 Nov 2025 12:28:15 +0000
Message-ID: <458801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458801
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build nixpkgs#python313Packages.speechbrain

This is cause whisperx to fail to build among other things.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/crw9z38zb1dl5q071wai6xdw4rfgv6fg-python3.13-speechbrain-1.0.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/379xcndg848b6ws310ljiydm6dzy1sxr-python3.13-speechbrain-1.0.3-dist
         /nix/store/x31n706qxw24aqfhc8mvbid9mzykzw0y-python3.13-speechbrain-1.0.3
       Last 25 log lines:
       >                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 1027, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/x31n706qxw24aqfhc8mvbid9mzykzw0y-python3.13-speechbrain-1.0.3/lib/python3.13/site-packages/speechbrain/__init__.py", line 6, in <module>
       >     from .core import Brain, Stage, create_experiment_directory, parse_arguments
       >   File "/nix/store/x31n706qxw24aqfhc8mvbid9mzykzw0y-python3.13-speechbrain-1.0.3/lib/python3.13/site-packages/speechbrain/core.py", line 39, in <module>
       >     from speechbrain.dataio.dataloader import LoopedLoader, SaveableDataLoader
       >   File "/nix/store/x31n706qxw24aqfhc8mvbid9mzykzw0y-python3.13-speechbrain-1.0.3/lib/python3.13/site-packages/speechbrain/dataio/dataloader.py", line 46, in <module>
       >     from speechbrain.dataio.dataset import DynamicItemDataset
       >   File "/nix/store/x31n706qxw24aqfhc8mvbid9mzykzw0y-python3.13-speechbrain-1.0.3/lib/python3.13/site-packages/speechbrain/dataio/dataset.py", line 15, in <module>
       >     from speechbrain.dataio.dataio import load_data_csv, load_data_json
       >   File "/nix/store/x31n706qxw24aqfhc8mvbid9mzykzw0y-python3.13-speechbrain-1.0.3/lib/python3.13/site-packages/speechbrain/dataio/dataio.py", line 36, in <module>
       >     check_torchaudio_backend()
       >     ~~~~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/x31n706qxw24aqfhc8mvbid9mzykzw0y-python3.13-speechbrain-1.0.3/lib/python3.13/site-packages/speechbrain/utils/torch_audio_backend.py", line 57, in check_torchaudio_backend
       >     available_backends = torchaudio.list_audio_backends()
       >                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > AttributeError: module 'torchaudio' has no attribute 'list_audio_backends'
       For full logs, run:
         nix log /nix/store/crw9z38zb1dl5q071wai6xdw4rfgv6fg-python3.13-speechbrain-1.0.3.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.6, NixOS, 25.11 (Xantusia), 25.11.20251031.2fb006b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458801
