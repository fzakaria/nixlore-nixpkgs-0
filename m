From: "CallMeEchoCodes" <CallMeEchoCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: skia-aseprite
Date: Thu, 01 Jan 2026 09:07:02 +0000
Message-ID: <475832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475832
X-GitHub-Login: CallMeEchoCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

* Attempt to build aseprite in any way (in my case i added it to my environment.systemPackages)
* The build will fail

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318190374

### Relevant log output

```console
error: builder for '/nix/store/ch8gz699xj6gvlc589ndg9jslzjz45q0-skia-aseprite-m124-08a5439a6b.drv' failed with exit code 1;
       last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/szngrgp5w6snlq713vklim5rgj2c0xxc-source
       > source root is source
       > Running phase: patchPhase
       > substitute(): ERROR: file 'include/private/SkSLProgramKind.h' does not exist
       For full logs, run 'nix log /nix/store/ch8gz699xj6gvlc589ndg9jslzjz45q0-skia-aseprite-m124-08a5439a6b.drv'.
```

### Additional context

I have very limited knowledge of how nix builds actually work but judging by the `patchPhase` right before the error I'm fairly sure that the issue is a patch into a file that no longer exists upstream.

### System metadata

fetching path input 'path:/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/echo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/echo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/echo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/echo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

No maintainers!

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475832
