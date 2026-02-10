From: "moonleay" <moonleay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ly: Fails to build on nixos unstable
Date: Tue, 10 Feb 2026 14:16:18 +0000
Message-ID: <489100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489100
X-GitHub-Login: moonleay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to enable ly using `services.displayManager.ly.enable = true;` in configuration.nix on NixOS Stable makes the build fail with reason: ln: failed to create symbolic link '/p' permission denied.

### Steps to reproduce

1. add `services.displayManager.ly.enable = true;` to configuration.nix
2. sudo nixos rebuild switch
3. bug!

### Expected behaviour

The package should build propperly.

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
error: Cannot build '/nix/store/h4ky63q99kk38gxczv3fand3xd1li3ns-ly-1.3.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2nizqcqdnran2vdxhqjdslgvb4vli46p-ly-1.3.1
       Last 6 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/hghn5hzphs3c2s7k2w7kyzbpkg715ai4-source
       > source root is source
       > Running phase: patchPhase
       > ln: failed to create symbolic link '/p': Permission denied
       For full logs, run:
         nix log /nix/store/h4ky63q99kk38gxczv3fand3xd1li3ns-ly-1.3.1.drv
error: Cannot build '/nix/store/2yw0lv8pm95x5w8wy4nqc0b4xvzl9sbj-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/58035mx2fccq52050ssqadvknc4pqbxj-dbus-1
error: Cannot build '/nix/store/fzvmbpidrk0wrnx9cijis6f8jzk7n85r-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xy1k92k51m22pfkp7c2dqjicmihkrvlf-system-path
error: Cannot build '/nix/store/x7ksigyj3j6d5zih13a5rs9d4lrp6ya1-nixos-system-nixos-26.05.20260208.d6c7193.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k9bwmzzx1nixr44m9jpf27m3f75nkqv1-nixos-system-nixos-26.05.20260208.d6c7193

----

Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hghn5hzphs3c2s7k2w7kyzbpkg715ai4-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
ln: failed to create symbolic link '/p': Permission denied
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`

### Notify maintainers

@Vonfry 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489100
