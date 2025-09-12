From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: docker-runc
Date: Fri, 12 Sep 2025 04:40:47 +0000
Message-ID: <442275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442275
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build .#pkgsCross.aarch64-multiplatform.docker

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/lmd3dxv11l4ng65gg8wdflma4xyvg3y5-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
patching script interpreter paths in .
./script/keyring_validate.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./script/check-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./script/setup_host_fedora.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./script/keyring_addkey.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./script/seccomp.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./script/release_sign.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./script/release_build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./script/prepare-cgroup-v2.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./tests/fuzzing/oss_fuzz_build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./tests/rootless.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./tests/cmd/seccompagent/gen-seccomp-example-cfg.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./tests/integration/helpers.bash: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./tests/integration/get-images.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./tests/integration/bootstrap-get-images.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
./man/md2man-all.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
make: /nix/store/i7y1rnmrr9j5f0pxbwfmddfnx9hra43h-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
make: /nix/store/i7y1rnmrr9j5f0pxbwfmddfnx9hra43h-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
make: /nix/store/i7y1rnmrr9j5f0pxbwfmddfnx9hra43h-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
make: /nix/store/i7y1rnmrr9j5f0pxbwfmddfnx9hra43h-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
make: /nix/store/i7y1rnmrr9j5f0pxbwfmddfnx9hra43h-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
go build -trimpath   -tags "seccomp" -ldflags "-X main.gitCommit= -X main.version= " -o runc .
make: /nix/store/i7y1rnmrr9j5f0pxbwfmddfnx9hra43h-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
make: *** [Makefile:77: runc-bin] Error 127
```

### Additional context

latest nixos/nixpkgs/master branch

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250908.b599843`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.1`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers


@drupol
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
GitHub: https://github.com/NixOS/nixpkgs/issues/442275
