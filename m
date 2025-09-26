From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: veloren: nixos assets path doesn't work when launched via $PATH / bare name
Date: Fri, 26 Sep 2025 05:18:12 +0000
Message-ID: <446235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446235
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I was trying to run Veloren in a system closure by just typing `veloren-voxygen`..

```
/run/current-system/sw/bin/veloren-voxygen -> /nix/store/ydqxmxk145p2rkpvak47ngz794x9rafn-veloren-0.17.0/bin/veloren-voxygen
```

```
Panic reason: Asset directory not found. In attempting to find it, we searched:
/nix/store/ydqxmxk145p2rkpvak47ngz794x9rafn-veloren-0.17.0/bin
/home/appvm/.local/share/veloren/
/usr/local/share/veloren/
/usr/share/veloren/
)
```

But turns out it does start fine using the full path `/nix/store/ydqxmxk145p2rkpvak47ngz794x9rafn-veloren-0.17.0/bin/veloren-voxygen`.

So looks like fix-assets-path.patch doesn't handle the symlink situation at all.

Oh, it's not even *specifically* the symlink, it's the bare name and `$PATH`. The patch uses `std::env::args().nth(0)` instead of `/proc/self/exe`.

### Steps to reproduce

Run veloren-voxygen via bare name / $PATH

### Expected behaviour

Should find assets (duh)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446235
