From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3XXPackages.skidl
Date: Tue, 12 May 2026 09:35:14 +0000
Message-ID: <519317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519317
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

On the current version of python, `skidl` refuses to build at all due to a dependency:
```
❯ nix build nixpkgs#python3Packages.skidl
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source/lib/customisation.nix:445:7:
          444|     // {
          445|       drvPath =
             |       ^
          446|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source/lib/customisation.nix:445:7:
          444|     // {
          445|       drvPath =
             |       ^
          446|         assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: future-1.0.0 not supported for interpreter python3.13
```
On older versions of python, `skidl` refuses to build due to a missing dependency:
```
❯ nix build nixpkgs#python312Packages.skidl --print-build-logs 

[...]

python3.12-skidl> Executing pythonImportsCheckPhase
python3.12-skidl> Check whether the following modules can be imported: skidl
python3.12-skidl> Traceback (most recent call last):
python3.12-skidl>   File "<string>", line 1, in <module>
python3.12-skidl>   File "<string>", line 1, in <lambda>
python3.12-skidl>   File "/nix/store/h3q2g9wq4x3q84164qsfm3lz5djj0bf3-python3-3.12.13/lib/python3.12/importlib/__init__.py", line 90, in import_module
python3.12-skidl>     return _bootstrap._gcd_import(name[level:], package, level)
python3.12-skidl>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.12-skidl>   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
python3.12-skidl>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
python3.12-skidl>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
python3.12-skidl>   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
python3.12-skidl>   File "<frozen importlib._bootstrap_external>", line 999, in exec_module
python3.12-skidl>   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
python3.12-skidl>   File "/nix/store/xsvxwdfi6kr25x5lka9a30riy4s1y8ff-python3.12-skidl-2.2.1/lib/python3.12/site-packages/skidl/__init__.py", line 51, in <module>
python3.12-skidl>     from .circuit import Circuit  # Circuit management
python3.12-skidl>     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.12-skidl>   File "/nix/store/xsvxwdfi6kr25x5lka9a30riy4s1y8ff-python3.12-skidl-2.2.1/lib/python3.12/site-packages/skidl/circuit.py", line 33, in <module>
python3.12-skidl>     from .node import Node
python3.12-skidl>   File "/nix/store/xsvxwdfi6kr25x5lka9a30riy4s1y8ff-python3.12-skidl-2.2.1/lib/python3.12/site-packages/skidl/node.py", line 14, in <module>
python3.12-skidl>     from simp_sexp import Sexp
python3.12-skidl> ModuleNotFoundError: No module named 'simp_sexp'
error: Cannot build '/nix/store/hqi45aiis937yf6slq84rd9mrq5rs40g-python3.12-skidl-2.2.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/sbp8gg869870641mnh3cm5v7q64a4yfz-python3.12-skidl-2.2.1-dist
         /nix/store/xsvxwdfi6kr25x5lka9a30riy4s1y8ff-python3.12-skidl-2.2.1
       Last 25 log lines:
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: skidl
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >   File "<string>", line 1, in <lambda>
       >   File "/nix/store/h3q2g9wq4x3q84164qsfm3lz5djj0bf3-python3-3.12.13/lib/python3.12/importlib/__init__.py", line 90, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 999, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/xsvxwdfi6kr25x5lka9a30riy4s1y8ff-python3.12-skidl-2.2.1/lib/python3.12/site-packages/skidl/__init__.py", line 51, in <module>
       >     from .circuit import Circuit  # Circuit management
       >     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/xsvxwdfi6kr25x5lka9a30riy4s1y8ff-python3.12-skidl-2.2.1/lib/python3.12/site-packages/skidl/circuit.py", line 33, in <module>
       >     from .node import Node
       >   File "/nix/store/xsvxwdfi6kr25x5lka9a30riy4s1y8ff-python3.12-skidl-2.2.1/lib/python3.12/site-packages/skidl/node.py", line 14, in <module>
       >     from simp_sexp import Sexp
       > ModuleNotFoundError: No module named 'simp_sexp'
       For full logs, run:
         nix log /nix/store/hqi45aiis937yf6slq84rd9mrq5rs40g-python3.12-skidl-2.2.1.drv
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
See above
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOwOS, 26.05 (Yarara), 26.05.20260427.1c3fe55`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source`

### Notify maintainers

@matthuszagh

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519317
