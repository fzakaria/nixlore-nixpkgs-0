From: "Amndeep7" <Amndeep7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildah: Doesn't build on aarch64-darwin
Date: Thu, 30 Oct 2025 19:26:55 +0000
Message-ID: <457068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457068
X-GitHub-Login: Amndeep7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Buildah is not being built and therefore installed properly on nix darwin (arm)

### Steps to reproduce

`nix-shell -p buildah` fails to build the application and temporarily install it

### Expected behaviour

Buildah successfully is installed

### Screenshots

_No response_

### Relevant log output

```console
$ nix-shell -p buildah
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these 2 derivations will be built:
  /nix/store/qyrfh3a667fznp4jw2ng8g2401wrp3ah-buildah-1.41.5.drv
  /nix/store/0z1vyf4770csiyb2d986flnwszixgvbf-buildah-wrapper-1.41.5.drv
building '/nix/store/qyrfh3a667fznp4jw2ng8g2401wrp3ah-buildah-1.41.5.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/irl1pq6hg8ng814ljhsyafz2m4d3ai6s-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
patching script interpreter paths in .
./btrfs_installed_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./tests/test_buildah_authentication.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./tests/test_runner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./tests/validate/buildahimages-are-sane: interpreter directive changed from "#!/bin/bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./tests/validate/pr-should-include-tests: interpreter directive changed from "#!/bin/bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./tests/validate/pr-should-include-tests.t: interpreter directive changed from "#!/bin/bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./tests/validate/whitespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh"
./tests/digest/make-v2sN: interpreter directive changed from "#!/bin/bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./tests/test_buildah_baseline.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./tests/helpers.bash.t: interpreter directive changed from "#!/bin/bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./tests/test_buildah_build_rpm.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./tests/conformance/testdata/tar-g/content.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./hack/get_ci_vm.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./hack/apparmor_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./hack/sqlite_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./hack/libsubid_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./hack/tree_status.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./hack/check_vendor_toolchain.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./hack/systemd_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./hack/build_speed.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh"
./contrib/cirrus/setup.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./contrib/cirrus/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./contrib/cirrus/logcollector.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./contrib/cirrus/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./examples/lighttpd.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./examples/all-the-things.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./examples/copy.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./release.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh"
./demos/buildah_multi_stage.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./demos/buildah-scratch-demo.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./demos/docker-compatibility-demo.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
./demos/buildah-bud-demo.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash"
make: git: No such file or directory
go build -ldflags '-X main.GitCommit= -X main.buildInfo=315532800 -X main.cniVersion=v1.3.0 ' -gcflags "" -o bin/buildah -tags "seccomp  exclude_graphdriver_btrfs   " ./cmd/buildah
test -z "" || chcon --verbose -t container_runtime_exec_t bin/buildah
make: Entering directory '/nix/var/nix/builds/nix-17464-2438241515/source/docs'
make: Leaving directory '/nix/var/nix/builds/nix-17464-2438241515/source/docs'
buildPhase completed in 43 seconds
Running phase: glibPreInstallPhase
Running phase: installPhase
make: Entering directory '/nix/var/nix/builds/nix-17464-2438241515/source/docs'
install -d //nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man/share/man/man1
install -m 0644 buildah*.1 //nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man/share/man/man1
install -m 0644 links/buildah*.1 //nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man/share/man/man1
make: Leaving directory '/nix/var/nix/builds/nix-17464-2438241515/source/docs'
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-17464-2438241515/ in /nix/store/zxxamj9jhcmg8mvc687y3hmmcllzpdpa-buildah-1.41.5...
patching script interpreter paths in /nix/store/zxxamj9jhcmg8mvc687y3hmmcllzpdpa-buildah-1.41.5
stripping (with command strip and flags -S) in  /nix/store/zxxamj9jhcmg8mvc687y3hmmcllzpdpa-buildah-1.41.5/bin
checking for references to /nix/var/nix/builds/nix-17464-2438241515/ in /nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man...
gzipping man pages under /nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man/share/man/
patching script interpreter paths in /nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 1.41.5 in the output of the command /nix/store/zxxamj9jhcmg8mvc687y3hmmcllzpdpa-buildah-1.41.5/bin/buildah --version
time="2025-10-30T15:22:13-04:00" level=warning msg="Error loading default container config when searching for local runtime: stat /private/var/empty/.config: no such file or directory"
time="2025-10-30T15:22:13-04:00" level=error msg="failed to setup From and Build flags: failed to get default container config: stat /private/var/empty/.config: no such file or directory"
error: Cannot build '/nix/store/qyrfh3a667fznp4jw2ng8g2401wrp3ah-buildah-1.41.5.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man
         /nix/store/zxxamj9jhcmg8mvc687y3hmmcllzpdpa-buildah-1.41.5
       Last 25 log lines:
       > make: git: No such file or directory
       > go build -ldflags '-X main.GitCommit= -X main.buildInfo=315532800 -X main.cniVersion=v1.3.0 ' -gcflags "" -o bin/buildah -tags "seccomp  exclude_graphdriver_btrfs   " ./cmd/buildah
       > test -z "" || chcon --verbose -t container_runtime_exec_t bin/buildah
       > make: Entering directory '/nix/var/nix/builds/nix-17464-2438241515/source/docs'
       > make: Leaving directory '/nix/var/nix/builds/nix-17464-2438241515/source/docs'
       > buildPhase completed in 43 seconds
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > make: Entering directory '/nix/var/nix/builds/nix-17464-2438241515/source/docs'
       > install -d //nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man/share/man/man1
       > install -m 0644 buildah*.1 //nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man/share/man/man1
       > install -m 0644 links/buildah*.1 //nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man/share/man/man1
       > make: Leaving directory '/nix/var/nix/builds/nix-17464-2438241515/source/docs'
       > Running phase: fixupPhase
       > checking for references to /nix/var/nix/builds/nix-17464-2438241515/ in /nix/store/zxxamj9jhcmg8mvc687y3hmmcllzpdpa-buildah-1.41.5...
       > patching script interpreter paths in /nix/store/zxxamj9jhcmg8mvc687y3hmmcllzpdpa-buildah-1.41.5
       > stripping (with command strip and flags -S) in  /nix/store/zxxamj9jhcmg8mvc687y3hmmcllzpdpa-buildah-1.41.5/bin
       > checking for references to /nix/var/nix/builds/nix-17464-2438241515/ in /nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man...
       > gzipping man pages under /nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man/share/man/
       > patching script interpreter paths in /nix/store/vlh0gh985vqll4x4a98274zkpc1m7jrk-buildah-1.41.5-man
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 1.41.5 in the output of the command /nix/store/zxxamj9jhcmg8mvc687y3hmmcllzpdpa-buildah-1.41.5/bin/buildah --version
       > time="2025-10-30T15:22:13-04:00" level=warning msg="Error loading default container config when searching for local runtime: stat /private/var/empty/.config: no such file or directory"
       > time="2025-10-30T15:22:13-04:00" level=error msg="failed to setup From and Build flags: failed to get default container config: stat /private/var/empty/.config: no such file or directory"
       For full logs, run:
         nix log /nix/store/qyrfh3a667fznp4jw2ng8g2401wrp3ah-buildah-1.41.5.drv
error: Cannot build '/nix/store/0z1vyf4770csiyb2d986flnwszixgvbf-buildah-wrapper-1.41.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/66b9mlrq2j1fyl5nkrb490gh8834c6pl-buildah-wrapper-1.41.5
         /nix/store/7ps495q51wg2i6m2a4h1181d4c8i7vdr-buildah-wrapper-1.41.5-man
```

### Additional context

_No response_

### System metadata

```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/a2awwif8wvk1jcgjqk104025g6lzr1jd-source`
 ```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@saschagrunert @vdemeester

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457068
