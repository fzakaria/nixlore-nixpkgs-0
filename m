From: "flying-sheep" <flying-sheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?hdf5:_tools_can=E2=80=99t_find_dylibs_(and_thus_don=E2=80=99t_s?= =?utf-8?q?tart)?=
Date: Thu, 26 Nov 2026 10:49:53 +0000
Message-ID: <593553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593553
X-GitHub-Login: flying-sheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

`hdf5`’s command-line tools fail to start on darwin. The tools are in the `bin` output but the dylibs are in `out`, and the executables only have relative rpaths:

```console
$ h5diff --version
dyld: Library not loaded: @rpath/libhdf5_tools.310.dylib
  Referenced from: /nix/store/…-hdf5-cpp-1.14.6-bin/bin/h5diff
  Reason: tried: '/nix/store/…-hdf5-cpp-1.14.6-bin/lib/libhdf5_tools.310.dylib' (no such file), …

$ otool -l $(nix build --print-out-paths nixpkgs#hdf5.bin)/bin/h5diff | grep -A2 LC_RPATH | grep path
  path @executable_path/../lib
  path @executable_path/
  path @loader_path/../lib
  path @loader_path/
```

### Steps to reproduce

```bash
nix run nixpkgs#hdf5.bin -- h5diff --version   # or any h5* tool
```

### Expected behaviour

doesn’t crash on start

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

497dd138ca ("hdf5: fix Darwin dylib install names") added `fixDarwinDylibNames`, but that only rewrites the dylibs’ own install names. The executables still reference `@rpath/…` with no rpath pointing at `$out/lib`.

Possible fixes: set `-DCMAKE_INSTALL_RPATH=${placeholder "out"}/lib`, or `install_name_tool -add_rpath $out/lib` on `$bin/bin/*` (then re-sign).

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 25.6.0, macOS 26.6.2`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.34.9`
- nixpkgs: `/nix/store/b2qy42pzwzyj0l0ha6q7p91w862793gf-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@markuskowa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/593553
