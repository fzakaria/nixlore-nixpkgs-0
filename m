From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cbmc
Date: Mon, 08 Dec 2025 08:54:35 +0000
Message-ID: <468915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468915
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

```
nix build 'github:NixOS/nixpkgs/d9bc5c7dceb30d8d6fafa10aeb6aa8a48c218454#cbmc' --system aarch64-darwin
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314315997

### Relevant log output

```console
[ 12%] Building CXX object src/goto-symex/CMakeFiles/goto-symex.dir/goto_symex.cpp.o
/private/tmp/nix-build-cbmc-6.8.0.drv-4/source/srccadical/src/arena.cpp:6:11: error: first argument in call to 'memset' is a pointer to non-trivially copyable type 'CaDiCaL::Ar>
    6 |   memset (this, 0, sizeof *this);
      |           ^
/private/tmp/nix-build-cbmc-6.8.0.drv-4/source/srccadical/src/arena.cpp:6:11: note: explicitly cast the pointer to silence this warning
    6 |   memset (this, 0, sizeof *this);
      |           ^
      |           (void*)
1 error generated.
make[2]: *** [cadical-build/CMakeFiles/cadical.dir/build.make:93: cadical-build/CMakeFiles/cadical.dir/src/arena.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs-24.11-darwin, nixpkgs-24.11-darwin-24.11-darwin"`
 - nixpkgs: `/nix/store/vamhlqc3jm8xsm4b725klmknzgfri3f3-nixpkgs-24.11-darwin/nixpkgs`

### Notify maintainers

@jiegec 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468915
