From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.curl-cffi
Date: Thu, 20 Aug 2026 20:55:00 +0000
Message-ID: <554820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554820
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

I actually can't reproduce this on a local checkout of `nixpkgs`, but it fails when attempting to actually update my system with the same error as Hydra

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342779256

### Relevant log output
```console
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-93970-3951586795/ in /nix/store/ik1iswv9rpd5g8d63mxwhijfv5zyn1vx-python3.14-curl-cffi-0.15.0...
patching script interpreter paths in /nix/store/ik1iswv9rpd5g8d63mxwhijfv5zyn1vx-python3.14-curl-cffi-0.15.0
stripping (with command strip and flags -S) in /nix/store/ik1iswv9rpd5g8d63mxwhijfv5zyn1vx-python3.14-curl-cffi-0.15.0/lib /nix/store/ik1iswv9rpd5g8d63mxwhijfv5zyn1vx-python3.14-curl-cffi-0.15.0/bin
checking for references to /nix/var/nix/builds/nix-93970-3951586795/ in /nix/store/1rbswkmx6pjy9pmqq1jrr47hcibgd3bc-python3.14-curl-cffi-0.15.0-dist...
patching script interpreter paths in /nix/store/1rbswkmx6pjy9pmqq1jrr47hcibgd3bc-python3.14-curl-cffi-0.15.0-dist
Rewriting #!/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7/bin/python3.14 to #!/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7
wrapping `/nix/store/ik1iswv9rpd5g8d63mxwhijfv5zyn1vx-python3.14-curl-cffi-0.15.0/bin/curl-cffi'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: curl_cffi
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7/lib/python3.14/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 759, in exec_module
  File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
  File "/nix/store/ik1iswv9rpd5g8d63mxwhijfv5zyn1vx-python3.14-curl-cffi-0.15.0/lib/python3.14/site-packages/curl_cffi/__init__.py", line 50, in <module>
    from .__version__ import __curl_version__, __description__, __title__, __version__  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ik1iswv9rpd5g8d63mxwhijfv5zyn1vx-python3.14-curl-cffi-0.15.0/lib/python3.14/site-packages/curl_cffi/__version__.py", line 15, in <module>
    __curl_version__ = _resolve_curl_version()
  File "/nix/store/ik1iswv9rpd5g8d63mxwhijfv5zyn1vx-python3.14-curl-cffi-0.15.0/lib/python3.14/site-packages/curl_cffi/__version__.py", line 10, in _resolve_curl_version
    from ._wrapper import ffi, lib
ImportError: dlopen(/nix/store/ik1iswv9rpd5g8d63mxwhijfv5zyn1vx-python3.14-curl-cffi-0.15.0/lib/python3.14/site-packages/curl_cffi/_wrapper.abi3.so, 0x0002): Library not loaded: @rpath/libcurl-impersonate.4.dylib
  Referenced from: <DFEC8072-8F52-38D5-BFCB-E510DB1B049E> /nix/store/ik1iswv9rpd5g8d63mxwhijfv5zyn1vx-python3.14-curl-cffi-0.15.0/lib/python3.14/site-packages/curl_cffi/_wrapper.abi3.so
  Reason: no LC_RPATH's found
```
### Additional context

_No response_

### System metadata
```
fetching path input 'path:/nix/store/5jyicr39gf79ybcv7bjwlaiqk7h2fhxz-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4dw2mganmnsxy31wyjll1vrn3gp5x345-lix-2.95.2/share`
 - nixpkgs: `/nix/store/5jyicr39gf79ybcv7bjwlaiqk7h2fhxz-source`

```
### Notify maintainers

@chuangzhu @sarahec

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554820
