From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tabula-py: read_pdf throws No JVM shared library file (libjvm.so) found
Date: Fri, 25 Jul 2025 02:56:01 +0000
Message-ID: <428214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428214
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Pretty much the following:
```
λ  python
Python 3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import tabula
>>> tabula.read_pdf("2028.pdf", pages="all", multiple_tables=False)
Traceback (most recent call last):
  File "<python-input-1>", line 1, in <module>
    tabula.read_pdf("2028.pdf", pages="all", multiple_tables=False)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dnb6qg32n7qfj53jh3a7igrzrvjngymb-python3-3.13.5-env/lib/python3.13/site-packages/tabula/io.py", line 400, in read_pdf
    output = _run(
        tabula_options,
    ...<3 lines>...
        force_subprocess=force_subprocess,
    )
  File "/nix/store/dnb6qg32n7qfj53jh3a7igrzrvjngymb-python3-3.13.5-env/lib/python3.13/site-packages/tabula/io.py", line 74, in _run
    _tabula_vm = TabulaVm(java_options=java_options, silent=options.silent)
  File "/nix/store/dnb6qg32n7qfj53jh3a7igrzrvjngymb-python3-3.13.5-env/lib/python3.13/site-packages/tabula/backend.py", line 45, in __init__
    jpype.startJVM(*java_options, convertStrings=False)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dnb6qg32n7qfj53jh3a7igrzrvjngymb-python3-3.13.5-env/lib/python3.13/site-packages/jpype/_core.py", line 267, in startJVM
    jvmpath = getDefaultJVMPath()
  File "/nix/store/dnb6qg32n7qfj53jh3a7igrzrvjngymb-python3-3.13.5-env/lib/python3.13/site-packages/jpype/_jvmfinder.py", line 70, in getDefaultJVMPath
    return finder.get_jvm_path()
           ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/dnb6qg32n7qfj53jh3a7igrzrvjngymb-python3-3.13.5-env/lib/python3.13/site-packages/jpype/_jvmfinder.py", line 204, in get_jvm_path
    raise JVMNotFoundException("No JVM shared library file ({0}) "
    ...<2 lines>...
                               .format(self._libfile))
jpype._jvmfinder.JVMNotFoundException: No JVM shared library file (libjvm.so) found. Try setting up the JAVA_HOME environment variable properly.
```
### Steps to reproduce

1. Install python with `tabula-py`
2. Run the commands as above
3. Observe error

### Expected behaviour

The PDF be parsed and the method return a list of dataframes

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I have a slight feeling that I'm missing something obvious here, but I haven't done any other installation steps other than just installing `tabula-py` in the past, so this shouldn't be user error.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.15.6, NixOS, 25.11 (Xantusia), 25.11.20250716.6e98748`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.4`
- nixpkgs: `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source`

### Notify maintainers

@fabaff please help :)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428214
