From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: veloren: dlopenable libwayland not found
Date: Fri, 26 Sep 2025 05:22:03 +0000
Message-ID: <446238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446238
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running Veloren in a Wayland-only environment without doing anything extra currently fails:

```
$ /nix/store/ydqxmxk145p2rkpvak47ngz794x9rafn-veloren-0.17.0/bin/veloren-voxygen
[..]
2025-09-26T05:19:37.144401Z ERROR veloren_voxygen::panic_handler: VOXYGEN HAS PANICKED

A critical error has occurred and Voxygen has been forced to terminate in an unusual manner. Details about the error can be found below.

Panic reason: Failed to initialize any backend! Wayland status: NoWaylandLib X11 status: XOpenDisplayFailed
```

Right, `NoWaylandLib`, because it's not referenced via anything (not on RPATH etc).

So currently it only works via e.g. `LD_LIBRARY_PATH=/nix/store/yb3bf4iyxzjhs51kgj3w7kw42ci9vx3n-wayland-1.24.0/lib/ /nix/store/ydqxmxk145p2rkpvak47ngz794x9rafn-veloren-0.17.0/bin/veloren-voxygen`

### Steps to reproduce

Run veloren-voxygen without an X11 `$DISPLAY`

### Expected behaviour

Should find a libwayland for dlopen()ing

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`
```

### Notify maintainers

@rnhmjoj @tomodachi94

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446238
