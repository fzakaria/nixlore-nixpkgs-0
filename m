From: "ylbeethoven" <ylbeethoven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubernetes-helm: fails to built on aarch64-darwin
Date: Fri, 12 Jun 2026 06:25:46 +0000
Message-ID: <530941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530941
X-GitHub-Login: ylbeethoven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

_kubernetes-helm_ 4.2.0 package failed to built on aarch64-darwin. x86_64-linux works fine

### Steps to reproduce

I am getting below error
```bash
➜ nix build github:NixOS/nixpkgs/nixpkgs-unstable#kubernetes-helm
error: Cannot build '/nix/store/c6kqmn1z0ybqwanzbb273pv6l2fb8qpj-kubernetes-helm-4.2.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/a8p3n3mqhzw12wldn91yhmd8zfkrhq5x-kubernetes-helm-4.2.0
       Last 12 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/5qdl6mp7rr6ax8nw2c1r4ja9l5xbm29b-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd/helm
       > Running phase: checkPhase
       > patching script interpreter paths in pkg/cmd/testdata/helmhome/helm/plugins/exitwith/exitwith.sh
       > pkg/cmd/testdata/helmhome/helm/plugins/exitwith/exitwith.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
       > substitute(): ERROR: file 'cmd/helm/dependency_build_test.go' does not exist
       For full logs, run:
         nix log /nix/store/c6kqmn1z0ybqwanzbb273pv6l2fb8qpj-kubernetes-helm-4.2.0.drv
```

Built from a specific commit (previous version) works
```bash
➜ nix build github:NixOS/nixpkgs/f59882096e06dfbccc8ca0cbd788a9e5d45a991c#kubernetes-helm
➜ result/bin/helm version
version.BuildInfo{Version:"v3.20.2", GitCommit:"v3.20.2", GitTreeState:"", GoVersion:"go1.26.1"}
```

### Expected behaviour

We should be able to build the package on aarch64-darwin

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5qdl6mp7rr6ax8nw2c1r4ja9l5xbm29b-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/helm
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
patching script interpreter paths in pkg/cmd/testdata/helmhome/helm/plugins/exitwith/exitwith.sh
pkg/cmd/testdata/helmhome/helm/plugins/exitwith/exitwith.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
substitute(): ERROR: file 'cmd/helm/dependency_build_test.go' does not exist
```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - nixpkgs: `/nix/store/p51y9mrn8fcmrhjmkn4dqkgdcvkbv7xx-source`
```

### Notify maintainers

@rlupton20 
@edude03 
@saschagrunert 
@Frostman 
@Chili-Man 
@techknowlogick 
     
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530941
