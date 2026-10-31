From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gcc/libgcc regular-libdir-includedir.patch
Date: Sat, 31 Oct 2026 21:30:03 +0000
Message-ID: <581548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581548
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build .#libgcc` with substituters disabled. You should expect to see a hash mismatch in a FOD for `regular-libdir-includedir.patch`.

This patch is fetched 3 times in nixpkgs:

* `pkgs/development/compilers/gcc/ng/common/libgcc/default.nix` In a `fetchpatch`, with the hash above
* `pkgs/os-specific/linux/minimal-bootstrap/gcc/common.nix`, In a `fetchurl` (presumably for bootstrap reasons), with the hash above
* `pkgs/development/compilers/gcc/ng/common/libssp/default.nix`, in a `fetchpatch`, with a different hash that is also out of date.

https://sourceware.org/ has changed something in the way patches are rendered, but not in a way that appears to materially change the code being patched.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/a9lsg0400h2z7nwywn3bj4kb935w9kvz-regular-libdir-includedir.patch.drv':
         specified: sha256-Cn7rvg1FI7H/26GzSe4pv5VW/gvwbwGqivAqEeawkwk=
            got:    sha256-unPDAwW0F6ZSjSNLRiO3zcTHPKZKflK+2Yu8SYX1e8Q=
```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.05 (Yarara), 26.05.20261029.6f06d20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/ydk30pf7qngrw0ws113m9p005p681rxy-source`
```

### Notify maintainers

@Ericson2314 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581548
