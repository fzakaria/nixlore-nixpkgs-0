From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: virtiofsd missing as dependency
Date: Wed, 06 May 2026 18:58:41 +0000
Message-ID: <517409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517409
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hi, the libvirt package is missing an (optional) dependency on the virtiofsd package. And even when it is installed manually it isn't usable (fails to start).

### Steps to reproduce

1. Crate a VM
2. Add the below XML to the domain (a virtiofs filesystem device)
3. Try to start it. => Observe it failing with "Error starting domain: operation failed: Unable to find a satisfying virtiofsd"
4. Then try to install the system package virtiofsd and also add `<binary path="/run/current-system/sw/bin/virtiofsd"/>` into the filesystem xml.
5. Try to start it again => Observe it failing but with different error message. "Error starting domain: internal error: virtiofsd died unexpectedly"
```xml
<filesystem type="mount" accessmode="passthrough">
  <driver type="virtiofs"/>
  <source dir="/"/>
  <target dir="Y"/>
  <readonly/>
  <address type="pci" domain="0x0000" bus="0x09" slot="0x00" function="0x0"/>
</filesystem>
```
### Expected behaviour

VM starting properly

### Screenshots

_No response_

### Relevant log output
```console
none, I tried it through virt-manager and all it shows is it's own stack trace because of the backend (libvirt) failing...
The only part that is relevant to the actual error of the backend are these two lines (as also stated above):

1) Error starting domain: operation failed: Unable to find a satisfying virtiofsd

2) Error starting domain: internal error: virtiofsd died unexpectedly
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOS, 25.11 (Xantusia), 25.11.10470.0c88e1f2bdb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11, nixos-25.05-25.05, nixos-25.11-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/h8i996g5ql53vn9gimxp4gmiviiymf5p-nixos-25.11/nixos`

### Notify maintainers

@fpletz @globin @lovesegfault

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517409
