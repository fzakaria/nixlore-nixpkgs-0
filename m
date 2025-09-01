From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ggshield: 1.40.0 -> 1.43.0
Date: Mon, 01 Sep 2025 19:35:37 +0000
Message-ID: <439303.c3243151187@nixpkgs.nixlore.dev>
In-Reply-To: <439303@nixpkgs.nixlore.dev>
References: <439303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439303#issuecomment-3243151187
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with:
```
error: builder for '/nix/store/j06iwl876lq155bvm4ni2xkkyd3v2wh3-python3.11-wasmer-1.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > shrinking RPATHs of ELF executables and libraries in /nix/store/893xkwdqppw57cq0zy0yd9phk0lxlkbb-python3.11-wasmer-1.2.0-dist
       > checking for references to /build/ in /nix/store/893xkwdqppw57cq0zy0yd9phk0lxlkbb-python3.11-wasmer-1.2.0-dist...
       > patching script interpreter paths in /nix/store/893xkwdqppw57cq0zy0yd9phk0lxlkbb-python3.11-wasmer-1.2.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: wasmer
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >   File "<string>", line 1, in <lambda>
       >   File "/nix/store/9bzwn5qvvgmczx0ilxacisf7cqiqlz9j-python3-3.11.13/lib/python3.11/importlib/__init__.py", line 126, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/mkxi5abrpmn6a9s9qsjapg981979jcj6-python3.11-wasmer-1.2.0/lib/python3.11/site-packages/wasmer/__init__.py", line 1, in <module>
       >     from .wasmer import *
       > ImportError: /nix/store/mkxi5abrpmn6a9s9qsjapg981979jcj6-python3.11-wasmer-1.2.0/lib/python3.11/site-packages/wasmer/wasmer.cpython-311-x86_64-linux-gnu.so: undefined symbol: __rust_probestack
       For full logs, run:
         nix log /nix/store/j06iwl876lq155bvm4ni2xkkyd3v2wh3-python3.11-wasmer-1.2.0.drv
error: 2 dependencies of derivation '/nix/store/si601wpibmsp2a7dpxzvb2813yvljlc3-python3.11-fastdiff-0.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7w57fqfwnw5qbrxfxp3kjjhdzwiqm7yf-python3.11-snapshottest-0.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jkd81hpaaf9fhqb8vg6mnnrbhsacy6iv-ggshield-1.43.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pixbw79dd5qxcag0l7kn12dgp8j9xhd0-review-shell.drv' failed to build
--------- Report for 'x86_64-linux' ---------
2 packages failed to build:
ggshield ggshield.dist
```
