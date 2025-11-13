From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amazon-ion: missing dependencies for c_ext module
Date: Thu, 13 Nov 2025 15:55:16 +0000
Message-ID: <461284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461284
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Current version of `amazon-ion` is packaged without C extension module. That native code provides ~60x times speedup ([link](https://github.com/amazon-ion/ion-python/blob/master/C_EXTENSION.md#performance-improvement)) for parsing Amazon text Ion files contrary to Python pure implementation.

### Steps to reproduce

```bash
nix build --print-build-logs --rebuild nixpkgs\#python3Packages.amazon-ion
```

Build log contains `ion-c build error`:

```plain
...
python3.12-amazon-ion> Running phase: patchPhase
python3.12-amazon-ion> substituteStream() in derivation python3.12-amazon-ion-0.13.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'setup.py')
python3.12-amazon-ion> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.12-amazon-ion> Running phase: configurePhase
python3.12-amazon-ion> no configure script, doing nothing
python3.12-amazon-ion> Running phase: buildPhase
python3.12-amazon-ion> Executing pypaBuildPhase
python3.12-amazon-ion> Creating a wheel...
python3.12-amazon-ion> pypa build flags: --no-isolation --outdir dist/ --wheel
python3.12-amazon-ion> * Getting build dependencies for wheel...
python3.12-amazon-ion> ion-c build error: Missing dependencies.
python3.12-amazon-ion> Using pure python implementation.
...
```

```bash
python -c 'import amazon.ion.simpleion as ion; print(ion.__IS_C_EXTENSION_SUPPORTED)'
```
```plain
False
```

### Expected behaviour

Built package should return `True` for `amazon.ion.simpleion.__IS_C_EXTENSION_SUPPORTED`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Checking [PyPy wheel](https://pypi.org/project/amazon.ion/0.13.0/#amazon.ion-0.13.0-cp311-cp311-manylinux_2_17_x86_64.manylinux2014_x86_64.whl) with

```bash
unzip -t amazon.ion-0.13.0-cp311-cp311-manylinux_2_17_x86_64.manylinux2014_x86_64.whl | grep ionc
```
```plain
    testing: amazon/ion/ioncmodule.c   OK
    testing: amazon/ion/ionc.cpython-311-x86_64-linux-gnu.so   OK
    testing: amazon/ion/_ioncmodule.h   OK
...
```

While Nixpkgs only shows header file

```bash
find /nix/store/2ls61x7031z7lsn9c677bv0wdyjnl217-python3.12-amazon-ion-0.13.0/ | grep ionc
```
```plain
/nix/store/2ls61x7031z7lsn9c677bv0wdyjnl217-python3.12-amazon-ion-0.13.0/lib/python3.12/site-packages/amazon/ion/_ioncmodule.h
```

P.S. Thank you for maintaining Nixpkgs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250925.25e53aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(mykola): `"nixpkgs-unstable-21.11pre310022.14b0f20fa1f"`
 - channels(root): `"nixos-21.11.334684.1158f346391"`
 - nixpkgs: `/nix/store/vsa2x9ddj2gw260mj0v2ww4iwfny17vf-source`

### Notify maintainers

@terlar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461284
