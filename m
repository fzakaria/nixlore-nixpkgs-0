From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre-web-0.6.25
Date: Mon, 23 Feb 2026 16:33:06 +0000
Message-ID: <493387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493387
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

hydra failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322102592#tabs-summary

### Relevant log output
```console
Checking runtime dependencies for calibreweb-0.6.25-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed calibreweb-0.6.25-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/np20df8gc695lj833bqip0hdps8da7bp-calibre-web-0.6.25
checking for references to /build/ in /nix/store/np20df8gc695lj833bqip0hdps8da7bp-calibre-web-0.6.25...
patching script interpreter paths in /nix/store/np20df8gc695lj833bqip0hdps8da7bp-calibre-web-0.6.25
stripping (with command strip and flags -S -p) in  /nix/store/np20df8gc695lj833bqip0hdps8da7bp-calibre-web-0.6.25/lib /nix/store/np20df8gc695lj833bqip0hdps8da7bp-calibre-web-0.6.25/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/4xiq43w80jhr3pw2wp2y73z5c93sqs62-calibre-web-0.6.25-dist
checking for references to /build/ in /nix/store/4xiq43w80jhr3pw2wp2y73z5c93sqs62-calibre-web-0.6.25-dist...
patching script interpreter paths in /nix/store/4xiq43w80jhr3pw2wp2y73z5c93sqs62-calibre-web-0.6.25-dist
Rewriting #!/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13 to #!/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12
wrapping `/nix/store/np20df8gc695lj833bqip0hdps8da7bp-calibre-web-0.6.25/bin/calibre-web'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: calibreweb
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/np20df8gc695lj833bqip0hdps8da7bp-calibre-web-0.6.25/lib/python3.13/site-packages/calibreweb/__init__.py", line 28, in <module>
    from cps.main import main
  File "/nix/store/np20df8gc695lj833bqip0hdps8da7bp-calibre-web-0.6.25/lib/python3.13/site-packages/calibreweb/cps/__init__.py", line 113, in <module>
    limiter = Limiter(key_func=True, headers_enabled=True, auto_check=False, swallow_errors=False)
TypeError: Limiter.__init__() got an unexpected keyword argument 'auto_check'
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`
```
### Notify maintainers

@pborzenkov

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493387
