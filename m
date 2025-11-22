From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: node_exporter: 1.10.2 fails to build due to wrong patch
Date: Sat, 22 Nov 2025 20:24:20 +0000
Message-ID: <464089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464089
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

```
error: builder for '/nix/store/54l5i5scda9q8paywkr3j0xy0wd1fxfl-node_exporter-1.10.2.drv' failed with exit code 1;
┃        last 13 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/xfz1jqmr9lck6l24sy0x8rd595ajczp3-source
┃        > source root is source
┃        > Running phase: patchPhase
┃        > applying patch /nix/store/c04q61brj8lbyv16g1ixxx3if7nkfgr8-83efcfe40411e06acd6cf29412d85b666739fa74.patch
┃        > patching file collector/filesystem_linux.go
┃        > Hunk #1 succeeded at 135 with fuzz 2 (offset 3 lines).
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > Running phase: buildPhase
┃        > Building subPackage .
┃        > # github.com/prometheus/node_exporter/collector
┃        > collector/filesystem_linux.go:141:9: labels.options undefined (type filesystemLabels has no field or method options)
```

Checking the patch at `/nix/store/c04q61brj8lbyv16g1ixxx3if7nkfgr8-83efcfe40411e06acd6cf29412d85b666739fa74.patch` shows that it introduces the line `lables.options = ""`, but the type of `labels` doesn't have this field; i.e. the patch (presumably taken over from the previous version) is incorrect.

Interestingly, checking in `nixpkgs` I was unable to find the patch or the location where it is downloaded, which is surprising. (Otherwise it would have been an easy fix).

### Steps to reproduce

Build system with `node_exporter` enabled.

### Expected behaviour

node_exporter builds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250928.e9f00bd`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/464089
