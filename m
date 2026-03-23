From: "SolarLiner" <SolarLiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: direnv: fails to build
Date: Mon, 23 Mar 2026 07:48:37 +0000
Message-ID: <502464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502464
X-GitHub-Login: SolarLiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Build steps for direnv specify `-linkmode=external`, which requires `cgo`, but cgo has been disabled by #502331, breaking the build.

### Steps to reproduce

`nix build nixpkgs#direnv`

### Expected behaviour

build succeeds

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/p8ywg6cpcln89lfcd8msn7sqvsajzy60-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
go build -ldflags '-linkmode=external -X main.bashPath=/nix/store/jmwaf39qpv4sblm2rf4gp3bhw0qgm885-bash-interactive-5.3p3/bin/bash' -o direnv
-linkmode=external requires external (cgo) linking, but cgo is not enabled
make: *** [GNUmakefile:68: direnv] Error 1
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/i2mnjncmkjkl0gd7jhvv6vlakvr9p9pm-source`

### Notify maintainers

@zimbatm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502464
