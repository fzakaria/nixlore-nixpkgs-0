From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: podman
Date: Fri, 05 Dec 2025 03:49:32 +0000
Message-ID: <467994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467994
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. Enter the Nix REPL.
```bash
nix repl
```
2. Get the latest stable nixos.
``` nix
:lf github:NixOS/nixpkgs/nixos-25.11
```
3. Try to cross-compile `podman` for `aarch64` from `x86_64`.
```nix
:b legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.podman
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/knc7gqgrkw2nz3bq792lnr87d82q859z-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/fz87i3ahz571ph3jbjw5rxn35ap6yx4r-hardcode-paths.patch
patching file vendor/go.podman.io/common/pkg/config/default.go
applying patch /nix/store/vf2xayw032nr3wnrc9f0bi885bmr4p99-rm-podman-mac-helper-msg.patch
patching file pkg/machine/machine_common.go
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
patching script interpreter paths in .
./.github/actions/check_cirrus_cron/cron_failures.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./.github/actions/check_cirrus_cron/make_email_body.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./.github/actions/check_cirrus_cron/rerun_failed_tasks.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/check_go_changes.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/cirrus_yaml_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3"
./contrib/cirrus/get-local-registry-script: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/lib.sh.t: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/logcollector.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/mac_cleanup.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/mac_env.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/mac_runner.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/mac_setup.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/pr-should-include-tests: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/pr-should-include-tests.t: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/pr-should-link-jira: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/pr-should-link-jira.t: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/postbuild.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/prebuild.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/runner.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/cirrus/setup_environment.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/dependencies/dependencies.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/pkginstaller/package.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/pkginstaller/scripts/postinstall: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/pkginstaller/scripts/preinstall: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./contrib/validatepr/validatepr.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./docker/docker.in: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
./docs/dckrman.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
./docs/remote-docs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/btrfs_installed_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/apparmor_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/check_root.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/get_ci_vm.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/libsubid_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/man-page-checker: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/markdown-preprocess: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3"
./hack/markdown-preprocess.t: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3"
./hack/podman-commands.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/podman-registry: interpreter directive changed from "#! /bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/podman-socat: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash -e"
./hack/podmansnoop: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python"
./hack/podmanv2-retry: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/systemd_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/tree_status.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/xref-docker-options: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/sqlite_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/bats: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/golangci-lint.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/install_golangci.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/make-and-check-size: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./hack/perf/bz-2162111.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
./hack/perf/create.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
./hack/perf/ps.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
./hack/perf/rm.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
./hack/perf/run.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
./hack/perf/start.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
./hack/perf/stop.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
./hack/perf/system-df.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
./pkg/machine/compression/testdata/gen-testdata.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./pkg/machine/e2e/scripts/fake_compose: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./test/apiv2/test-apiv2: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./test/buildah-bud/apply-podman-deltas: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./test/buildah-bud/run-buildah-bud-tests: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./test/compose/test-compose: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./test/system/build-systemd-image: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./test/system/build-testimage: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
./test/system/helpers.t: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash: line 1: git: command not found
CGO_ENABLED=1 GOOS=linux GOARCH=arm64 go build \
	 \
	-ldflags ' -X github.com/containers/podman/v5/libpod/define.buildInfo=315532800  -X github.com/containers/podman/v5/libpod/config._installPrefix=/nix/store/spcp64fjfr1w5wz01p9x6iikibhvbrcy-podman-aarch64-unknown-linux-gnu-5.7.0 -X github.com/containers/podman/v5/libpod/config._etcDir=/etc -X github.com/containers/podman/v5/pkg/systemd/quadlet._binDir=/nix/store/spcp64fjfr1w5wz01p9x6iikibhvbrcy-podman-aarch64-unknown-linux-gnu-5.7.0/bin -X go.podman.io/image/v5/signature/internal/sequoia.sequoiaLibraryDir='""' -X go.podman.io/common/pkg/config.additionalHelperBinariesDir=/nix/store/spcp64fjfr1w5wz01p9x6iikibhvbrcy-podman-aarch64-unknown-linux-gnu-5.7.0/libexec/podman ' \
	-tags "grpcnotrace    systemd   seccomp " \
	-o bin/podman ./cmd/podman
test -z "" || chcon -t container_runtime_exec_t bin/podman
CGO_ENABLED=1 \
	go build \
	 \
	-o bin/rootlessport ./cmd/rootlessport
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash: line 1: git: command not found
CGO_ENABLED=1 GOOS=linux GOARCH=arm64 go build \
	 \
	-ldflags ' -X github.com/containers/podman/v5/libpod/define.buildInfo=315532800  -X github.com/containers/podman/v5/libpod/config._installPrefix=/nix/store/spcp64fjfr1w5wz01p9x6iikibhvbrcy-podman-aarch64-unknown-linux-gnu-5.7.0 -X github.com/containers/podman/v5/libpod/config._etcDir=/etc -X github.com/containers/podman/v5/pkg/systemd/quadlet._binDir=/nix/store/spcp64fjfr1w5wz01p9x6iikibhvbrcy-podman-aarch64-unknown-linux-gnu-5.7.0/bin -X go.podman.io/image/v5/signature/internal/sequoia.sequoiaLibraryDir='""' -X go.podman.io/common/pkg/config.additionalHelperBinariesDir=/nix/store/spcp64fjfr1w5wz01p9x6iikibhvbrcy-podman-aarch64-unknown-linux-gnu-5.7.0/libexec/podman ' \
	-tags "grpcnotrace    systemd   seccomp " \
	-o bin/quadlet ./cmd/quadlet
hack/markdown-preprocess
if [ ! -x "./test/tools/build/go-md2man" ]; then \
	make -C test/tools build/go-md2man GOOS=linux GOARCH=amd64; \
fi
make[1]: Entering directory '/build/source/test/tools'
go build -o build/go-md2man ./vendor/github.com/cpuguy83/go-md2man/v2
# github.com/cpuguy83/go-md2man/v2
loadinternal: cannot find runtime/cgo
/nix/store/g496wfz39cc1k5dxlf3rl5pc5zv534pi-go-1.25.4/share/go/pkg/tool/linux_amd64/link: running aarch64-unknown-linux-gnu-gcc failed: exit status 1
/nix/store/krpln5hrkz5l1r7b72az5v993lxww6p0-aarch64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/aarch64-unknown-linux-gnu-gcc -m64 -o $WORK/b001/exe/a.out -rdynamic /build/go-link-2457004063/go.o
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'

make[1]: *** [Makefile:28: build/go-md2man] Error 1
make[1]: Leaving directory '/build/source/test/tools'
make: *** [Makefile:1018: .install.md2man] Error 2
```

### Additional context

This worked on `nixos-25.05`, so it appears to be a regression in `nixos-25.11`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.11 (Xantusia), 25.11.20251202.1aab892`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/nkr0b18rq2fm67mxv5w26sf03p2bbxqb-source`

### Notify maintainers

@saschagrunert 
@vdemeester 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/467994
