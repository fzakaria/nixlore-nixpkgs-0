From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocmPackages.aotriton.x86_64-linux
Date: Wed, 18 Nov 2026 23:21:15 +0000
Message-ID: <590147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590147
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

have immich in system programs
nix flake update
rebuild system
build fails while compiling `aotriton-0.12b`, using Python 3.14 and Triton 3.9.0.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/354191240

### Relevant log output

```console
aotriton-0.12b> triton.compiler.errors.CompilationError: at 287:44:
...
aotriton-0.12b>                 q_ptrs0, q_ptrs1, q_ptrs2 = composed_ptrs(Q,
aotriton-0.12b>                                             ^
aotriton-0.12b> ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/2qqib1x1z84dy872lnyv7z1ccny73mmm-aotriton-0.12b.drv'.
```

### Additional context

The failed system build uses python3.14-triton-3.9.0. immich-machine-learning-3.4.1 is a downstream failure: its dependency aotriton-0.12b fails first. The same dependency failure then prevents the system configuration from building.

The traceback points at composed_ptrs(Q, ...) during Triton compilation. I don’t know whether this is an incompatibility between these package versions or another issue; the full log may clarify that.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1-cachyos, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.24.1) 2.35.3`
 - nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`

### Notify maintainers

@diogotcorreia 
@kai-tub 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590147
