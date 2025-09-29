From: "haykh" <haykh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/blender: openvdb python module not available
Date: Mon, 29 Sep 2025 20:09:26 +0000
Message-ID: <447287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447287
X-GitHub-Login: haykh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Default Blender binaries downloaded from their website always include the `openvdb` Python module, but the `nixpkgs` module does not. 

### Steps to reproduce

Install the Blender (via `pkgs.blender` or `pkgs.blender-hip`), open the app, and enter the Python shell. Try calling
```python
import pyopenvdb
```
or
```python
import openvdb
```

Both modules are indicated as not found.

### Expected behaviour

`import openvdb` (or `import pyopenvdb`) has to work properly, i.e., the module has to come bundled with the built-in Python of the Blender.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is quite a big deal, since even if I build `pyopenvdb` separately as an `.so`, simply appending the `sys.path` inside the Python won't allow me to import it either (I often do that with other Python modules I need in Blender on other non-NixOS systems). So it basically cuts down the functionality of Blender.

Building `pyopenvdb` can be done through their source code, with the following `cmake` flags: `-D OPENVDB_BUILD_PYTHON_MODULE=ON -D OPENVDB_PYTHON_WRAP_ALL_GRID_TYPES=ON -D USE_NUMPY=ON -D OPENVDB_BUILD_CORE=OFF` (notice, that it's skipping the core). And you will need to have, `pkgs.openvdb`, `pkgs.c-blosc`, `pkgs.tbb`, `pkgs.zlib`, and `pkgs.boost`.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.16.5, NixOS, 25.05 (Warbler), 25.05.20250920.b2a3852`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.5`
- nixpkgs: `/nix/store/gg9fmyvsizavv6x9srffip7kky023x07-source`

### Notify maintainers

@amarshall, @veprbl

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447287
