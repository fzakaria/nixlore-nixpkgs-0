From: "bpavuk" <bpavuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python314Packages.rzpipe: `OSError: librz_core.so.0.8: cannot open shared object file: No such file or directory`
Date: Sat, 24 Jan 2026 21:11:10 +0000
Message-ID: <483465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483465
X-GitHub-Login: bpavuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

A critical exception occurs whenever a Python script imports the `rzpipe` module:
```
...
    return _dlopen(name, mode)
OSError: librz_core.so.0.8: cannot open shared object file: No such file or directory
```
### Steps to reproduce

- Create a Nix devshell with `python314Packages.rzpipe` and Python
- Write a Python script that imports `rzpipe`. Just importing is enough.
- Run the script
- Observe the chaos

### Expected behaviour

`rz-pipe` works as intended.

### Screenshots

_No response_

### Relevant log output
```console
File "/nix/store/0vrfsdc5fdwkv2sb5g1rp39dn2wyfbbj-python3.13-rzpipe-0.6.2/lib/python3.13/site-packages/rzpipe/__init__.py", line 37, in <module>
    from .open_sync import open
  File "/nix/store/0vrfsdc5fdwkv2sb5g1rp39dn2wyfbbj-python3.13-rzpipe-0.6.2/lib/python3.13/site-packages/rzpipe/open_sync.py", line 16, in <module>
    from .open_base import OpenBase
  File "/nix/store/0vrfsdc5fdwkv2sb5g1rp39dn2wyfbbj-python3.13-rzpipe-0.6.2/lib/python3.13/site-packages/rzpipe/open_base.py", line 25, in <module>
    from .native import RzCore
  File "/nix/store/0vrfsdc5fdwkv2sb5g1rp39dn2wyfbbj-python3.13-rzpipe-0.6.2/lib/python3.13/site-packages/rzpipe/native.py", line 17, in <module>
    lib = CDLL(lib_name)
  File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/ctypes/__init__.py", line 361, in __init__
    self._handle = self._load_library(name, mode, handle, winmode)
                   ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/ctypes/__init__.py", line 401, in _load_library
    return _dlopen(name, mode)
OSError: librz_core.so.0.8: cannot open shared object file: No such file or directory
```
### Additional context

An example script:
```python
def main():
    import sys
    import rzpipe
    
    print(sys.argv)

    # rz = rzpipe.open(sys.argv[1])


if __name__=="__main__":
    main()

```
It will not even output CLI arguments.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`

### Notify maintainers

@fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483465
