From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: /usr/bin/sh: No such file or directory
Date: Fri, 06 Mar 2026 22:21:21 +0000
Message-ID: <497379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497379
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have enabled virtualization with Virt-Manager, which uses libvirt. Upon upgrading my system yesterday, I noticed that I could no longer connect to libvirt. Looking at my journal, I see the following repeating:
```log
virt-secret-init-encryption.service: Failed at step EXEC spawning /usr/bin/sh: No such file or directory
virt-secret-init-encryption.service: Main process exited, code=exited, status=203/EXEC
virt-secret-init-encryption.service: Failed with result 'exit-code'.
Failed to start virt-secret-init-encryption.service.
Dependency failed for libvirt legacy monolithic daemon.
libvirtd.service: Job libvirtd.service/start failed with result 'dependency'.
```

I suppose this is the root of the issue, but I am unsure.

### Steps to reproduce

Enable virtualization with libvirt.

### Expected behaviour

libvirt starts and works.

### Screenshots

_No response_

### Relevant log output

```console
virt-secret-init-encryption.service: Failed at step EXEC spawning /usr/bin/sh: No such file or directory
virt-secret-init-encryption.service: Main process exited, code=exited, status=203/EXEC
virt-secret-init-encryption.service: Failed with result 'exit-code'.
Failed to start virt-secret-init-encryption.service.
Dependency failed for libvirt legacy monolithic daemon.
libvirtd.service: Job libvirtd.service/start failed with result 'dependency'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 26.05 (Yarara), 26.05pre958232.80bdc1e5ce51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6lbxsy2gpv5i0c1nsj2k4hkhfk8cwllw-nixos/nixos`

### Notify maintainers

@fpletz @lovesegfault @phip1611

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
GitHub: https://github.com/NixOS/nixpkgs/issues/497379
