From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker_29: init at 29.1.2, docker_28: 28.5.1 -> 28.5.2, docker: default to docker_29
Date: Mon, 08 Dec 2025 16:50:22 +0000
Message-ID: <469004.c3628000034@nixpkgs.nixlore.dev>
In-Reply-To: <469004@nixpkgs.nixlore.dev>
References: <469004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469004#issuecomment-3628000034
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469004`
Commit: [`6ff3098d3b2091db6c33ba441614b2098434b979`](https://github.com/NixOS/nixpkgs/commit/6ff3098d3b2091db6c33ba441614b2098434b979) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ff3098d3b2091db6c33ba441614b2098434b979..pull/469004/head))
Merge: [`35f1e40fbc2890444306d85aac71aa81985051e1`](https://github.com/NixOS/nixpkgs/commit/35f1e40fbc2890444306d85aac71aa81985051e1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/20033720049

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- copacetic
- tests.devShellTools.nixos

  :white_check_mark: 21 packages built:

- airlift
- airlift.dist
- charliecloud
- devcontainer
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_28
- fn-cli
- gefyra
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tarsum
- wrkflw

---

Error logs: `x86_64-linux`

copacetic
<pre>Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/project-copacetic/copacetic/integration/multiarch	0.040s [no tests to run]
ok  	github.com/project-copacetic/copacetic/integration/singlearch	0.033s [no tests to run]
ok  	github.com/project-copacetic/copacetic/pkg/buildkit	0.022s
ok  	github.com/project-copacetic/copacetic/pkg/buildkit/connhelpers	0.157s
ok  	github.com/project-copacetic/copacetic/pkg/common	0.134s
ok  	github.com/project-copacetic/copacetic/pkg/imageloader	0.071s
ok  	github.com/project-copacetic/copacetic/pkg/patch	0.917s
ok  	github.com/project-copacetic/copacetic/pkg/pkgmgr	0.082s
ok  	github.com/project-copacetic/copacetic/pkg/report	0.013s
ok  	github.com/project-copacetic/copacetic/pkg/test_utils	0.012s
ok  	github.com/project-copacetic/copacetic/pkg/types/v1alpha1	0.009s
time=&quot;2025-12-08T15:58:49Z&quot; level=warning msg=&quot;EOL Check: OS/Version cbl-mariner/5 not found in the database (404).&quot;
time=&quot;2025-12-08T15:58:49Z&quot; level=warning msg=&quot;EOL Check: Rate limited by API for ubuntu/22.04 (429).&quot;
--- FAIL: TestLogPipe (0.02s)
    log_test.go:37: LogPipe() did not finish write within 10ms
FAIL
FAIL	github.com/project-copacetic/copacetic/pkg/utils	0.060s
FAIL</pre>

tests.devShellTools.nixos
<pre>docker: must succeed: docker run --rm -it nix-shell-build-derivation
docker # [  890.492695] dockerd[914]: time=&quot;2025-12-08T16:14:42.110213210Z&quot; level=error msg=&quot;Error saving dying container to disk: invalid output path: stat /var/lib/docker/containers/a7bd0aa5db2c5eb78fd3ff696e58b78e00cafcad076e09d6add6d97709084de3: no such file or directory&quot;
docker # [  890.505976] dockerd[914]: time=&quot;2025-12-08T16:14:42.123453999Z&quot; level=error msg=&quot;Handler for POST /v1.52/containers/create returned error: apply layer error for \&quot;\&quot;: failed to prepare extraction snapshot \&quot;extract-96153602-dRRF sha256:775f6077b7121e2879ea7c0568a68e6b07568bcd75462c03c21cb2d213ff40a7\&quot;: failed to create prepare snapshot dir: mkdir /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.overlayfs/snapshots/new-852493081/fs: no space left on device&quot;
docker # docker: Error response from daemon: apply layer error for &quot;&quot;: failed to prepare extraction snapshot &quot;extract-96153602-dRRF sha256:775f6077b7121e2879ea7c0568a68e6b07568bcd75462c03c21cb2d213ff40a7&quot;: failed to create prepare snapshot dir: mkdir /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.overlayfs/snapshots/new-852493081/fs: no space left on device
docker #
docker # Run &#x27;docker run --help&#x27; for more information
docker: output:
!!! Test &quot;buildNixShellImage: can build derivations&quot; failed with error: &quot;command `docker run --rm -it nix-shell-build-derivation` failed (exit code 125)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 58, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `docker run --rm -it nix-shell-build-derivation` failed (exit code 125)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 22 packages built:

- airlift
- airlift.dist
- charliecloud
- copacetic
- devcontainer
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_28
- fn-cli
- gefyra
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tarsum
- wrkflw

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- copacetic

  :white_check_mark: 16 packages built:

- airlift
- airlift.dist
- devcontainer
- docker (docker-client, docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_28
- fn-cli
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tarsum
- wrkflw

---

Error logs: `x86_64-darwin`

copacetic
<pre>Building subPackage ./test/e2e/multiplatform-plugin
github.com/project-copacetic/copacetic/test/e2e/multiplatform-plugin: no non-test Go files in /nix/build/nix-17003-2149356445/source/test/e2e/multiplatform-plugin
Building subPackage ./test/e2e/plugin
github.com/project-copacetic/copacetic/test/e2e/plugin: no non-test Go files in /nix/build/nix-17003-2149356445/source/test/e2e/plugin
Building subPackage ./test/e2e/push
github.com/project-copacetic/copacetic/test/e2e/push: no non-test Go files in /nix/build/nix-17003-2149356445/source/test/e2e/push
buildPhase completed in 8 minutes 51 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/project-copacetic/copacetic/integration/multiarch	1.615s [no tests to run]
ok  	github.com/project-copacetic/copacetic/integration/singlearch	1.335s [no tests to run]
time=&quot;2025-12-08T16:04:06Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-12-08T16:04:06Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-12-08T16:04:06Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
--- FAIL: TestQemuAvailable_Mocked (0.01s)
    --- FAIL: TestQemuAvailable_Mocked/no_match_at_all (0.00s)
        buildkit_test.go:512: QemuAvailable() = true, want false
FAIL
FAIL	github.com/project-copacetic/copacetic/pkg/buildkit	1.509s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- copacetic

  :white_check_mark: 16 packages built:

- airlift
- airlift.dist
- devcontainer
- docker (docker-client, docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_28
- fn-cli
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tarsum
- wrkflw

---

Error logs: `aarch64-darwin`

copacetic
<pre>Building subPackage ./test/e2e/multiplatform-plugin
github.com/project-copacetic/copacetic/test/e2e/multiplatform-plugin: no non-test Go files in /nix/build/nix-6499-2844614553/source/test/e2e/multiplatform-plugin
Building subPackage ./test/e2e/plugin
github.com/project-copacetic/copacetic/test/e2e/plugin: no non-test Go files in /nix/build/nix-6499-2844614553/source/test/e2e/plugin
Building subPackage ./test/e2e/push
github.com/project-copacetic/copacetic/test/e2e/push: no non-test Go files in /nix/build/nix-6499-2844614553/source/test/e2e/push
buildPhase completed in 2 minutes 40 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/project-copacetic/copacetic/integration/multiarch	0.024s [no tests to run]
ok  	github.com/project-copacetic/copacetic/integration/singlearch	0.033s [no tests to run]
time=&quot;2025-12-08T15:51:26Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-12-08T15:51:26Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
time=&quot;2025-12-08T15:51:26Z&quot; level=warning msg=&quot;Running on macOS, assuming Docker Desktop handles emulation.&quot;
--- FAIL: TestQemuAvailable_Mocked (0.00s)
    --- FAIL: TestQemuAvailable_Mocked/no_match_at_all (0.00s)
        buildkit_test.go:512: QemuAvailable() = true, want false
FAIL
FAIL	github.com/project-copacetic/copacetic/pkg/buildkit	0.034s
FAIL</pre>
