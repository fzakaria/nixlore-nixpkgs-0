From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emscriptenPackages.libxml2
Date: Mon, 23 Mar 2026 13:20:06 +0000
Message-ID: <502641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502641
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

depends on `emscriptenPackages.zlib` which is also broken, but with patch from https://github.com/NixOS/nixpkgs/issues/339349#issuecomment-4105008539 build still fails.

the override [disables autoreconfHook](https://github.com/NixOS/nixpkgs/blob/6c9a78c09ff4d6c21d0319114873508a6ec01655/pkgs/top-level/emscripten-packages.nix#L61) and then tries to call the `./configure` script through `emconfigure`.
Old versions (releases) of the libxml2 source were downloaded from the gnome mirror, which (still) include a generated configure script.
However, since https://github.com/NixOS/nixpkgs/commit/2c5c02846e7591d1ceae61e4019237a919b1fca0 the `libxml2` package has started pulling the source from Gitlab's tagged releases, that don't include a configure script (it's gitignored, and needs autoreconf to generate it).

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
patching file test/relaxng/include/include-limit_3.rng
Running phase: autoreconfPhase
autoreconfPhase not used...
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
configure: ./configure --prefix=/nix/store/y7mh7jkkxbqjkrdphr6fkslp5s01vcpj-emscripten-libxml2-2.15.1 --without-python
emconfigure: error: './configure --prefix=/nix/store/y7mh7jkkxbqjkrdphr6fkslp5s01vcpj-emscripten-libxml2-2.15.1 --without-python' failed: [Errno 2] No such file or directory: './configure'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.17, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - channels(f0x): `"nixos-23.05"`
 - nixpkgs: `/nix/store/av2r1cgvq5gc48640qbnkzb0msy7id0a-yv7rv5vxqnl8azzkalpwckr1rkrpfdbk-25.11-48652e`

### Notify maintainers

@qknight I think?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502641
