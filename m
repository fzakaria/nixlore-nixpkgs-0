From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zeroc-ice
Date: Thu, 01 Jan 2026 16:40:31 +0000
Message-ID: <475949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475949
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A zeroc-ice`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

All build links 404?

### Relevant log output
```console
gcc -O2 -fPIC -Wno-maybe-uninitialized -Wno-implicit-function-declaration -Wno-unused-result   -c -o directive.o directive.c
copying path '/nix/store/cl6xyak1gypkqk8rphck1f40nxa9rbdp-python3.13-passlib-1.9.3' from 'https://cache.nixos.org'...
gcc -O2 -fPIC -Wno-maybe-uninitialized -Wno-implicit-function-declaration -Wno-unused-result   -c -o eval.o eval.c
gcc -O2 -fPIC -Wno-maybe-uninitialized -Wno-implicit-function-declaration -Wno-unused-result   -c -o expand.o expand.c
gcc -O2 -fPIC -Wno-maybe-uninitialized -Wno-implicit-function-declaration -Wno-unused-result   -c -o main.o main.c
main.c: In function 'mcpp_lib_main':
main.c:305:5: error: too many arguments to function 'mb_init'; expected 0, have 1
  305 |     mb_init(TRUE);      /* Should be initialized prior to get options   */
      |     ^~~~~~~
In file included from main.c:39:
internal.H:419:17: note: declared here
  419 | extern void     mb_init();
      |                 ^~~~~~~
make: *** [<builtin>: main.o] Error 1
```
### Additional context

Possibly related https://github.com/NixOS/nixpkgs/issues/475479

### System metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/72ym7zz89wa91k3g4vz2g97pma1n51zy-xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`
```
### Notify maintainers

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

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475949
