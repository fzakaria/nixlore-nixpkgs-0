From: "TimP4w" <TimP4w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.disable-unredirect: Wrong extension installed instead
Date: Fri, 25 Jul 2025 17:41:13 +0000
Message-ID: <428405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428405
X-GitHub-Login: TimP4w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Should:
When adding the extension `gnomeExtensions.disable-unredirect` it should add [disable-unredirect@exeos](https://extensions.gnome.org/extension/8008/disable-unredirect/)

Is:
However it installs `gnomeExtensions.disable-unredirect-fullscreen-windows` instead [disable-unredirect@vaina.lt](https://extensions.gnome.org/extension/1873/disable-unredirect-fullscreen-windows/)


Reason:
I suspect it's because of this line https://github.com/NixOS/nixpkgs/blob/3ff0e34b1383648053bba8ed03f201d3466f90c9/pkgs/desktops/gnome/extensions/default.nix#L98

Where an alias for `disable-unredirect-fullscreen-windows` is defined that collides with `disable-unredirect`. The line should be removed. 

### Steps to reproduce

```nix
environment.systemPackages =
    with pkgs;
    [
      gnomeExtensions.disable-unredirect
    ];

```

### Expected behaviour

Should install the correct extension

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
 - host os: `Linux 6.15.6, NixOS, 25.05 (Warbler), 25.05.20250715.32a4e87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gx1xw4qcjikfgygmsfj0dm4iahmf6cxk-source`
```

### Notify maintainers

@honnip 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428405
