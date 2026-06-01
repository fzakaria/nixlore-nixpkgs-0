From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] docker: default to docker_29
Date: Mon, 01 Jun 2026 21:50:21 +0000
Message-ID: <526879.c4596797963@nixpkgs.nixlore.dev>
In-Reply-To: <526879@nixpkgs.nixlore.dev>
References: <526879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526879#issuecomment-4596797963
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526879`
Commit: `8da4e076fabaa2c0bd303972dbaa184707eab2f8`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 16 packages built:

- airlift
- charliecloud
- copacetic
- devcontainer
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- pipework
- python312Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker
- tarsum
- wrkflw

---

tests.devShellTools.nixos
<pre>docker # [  181.696503] dockerd[846]: time=&quot;2026-06-01T21:49:53.969645836Z&quot; level=info msg=&quot;apply failure, attempting cleanup&quot; error=&quot;failed to extract layer sha256:0e5adb009c558f5817ad4545e99fb63a170aeec64ca7cf9d05e904b1ba7d11ba: write /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.overlayfs/snapshots/349/fs/nix/store/8ybmj60hvhl7g6kl6zhwq3zyyg4hfz5g-gcc-14.3.0/libexec/gcc/aarch64-unknown-linux-gnu/14.3.0/lto1: no space left on device&quot; key=&quot;extract-476557002-PkF5 sha256:4c671e59731ae181913f3e3872b397b0919068db831881e1dedcb59ff068ed89&quot;
docker: (finished: must succeed: /nix/store/djcgz8vnv67h1b795nrn586wfx89w71y-stream-nix-shell-build-derivation | docker load, in 13.69 seconds)
docker: must succeed: docker run --rm -it nix-shell-build-derivation
docker # [  181.772268] dockerd[846]: time=&quot;2026-06-01T21:49:54.045440128Z&quot; level=error msg=&quot;Error saving dying container to disk: invalid output path: stat /var/lib/docker/containers/5606d9aabe1ef4aa7c7db89a30fbfcc7a789d7f2ac39eaf4d02e5362d3bfb445: no such file or directory&quot;
docker # [  181.774422] dockerd[846]: time=&quot;2026-06-01T21:49:54.047531169Z&quot; level=error msg=&quot;Handler for POST /containers/create returned error&quot; error-response=&quot;apply layer error for \&quot;\&quot;: failed to prepare extraction snapshot \&quot;extract-35382711-f4Hr sha256:4c671e59731ae181913f3e3872b397b0919068db831881e1dedcb59ff068ed89\&quot;: failed to create prepare snapshot dir: failed to create temp dir: mkdir /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.overlayfs/snapshots/new-1856003458: no space left on device&quot; method=POST module=api request-url=/v1.54/containers/create status=500 vars=&quot;map[version:1.54]&quot;
docker # docker: Error response from daemon: apply layer error for &quot;&quot;: failed to prepare extraction snapshot &quot;extract-35382711-f4Hr sha256:4c671e59731ae181913f3e3872b397b0919068db831881e1dedcb59ff068ed89&quot;: failed to create prepare snapshot dir: failed to create temp dir: mkdir /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.overlayfs/snapshots/new-1856003458: no space left on device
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
kill machine (pid 11)
qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/w9v0xf1jg5agcxrn8fzl3nxqsrrbxam4-python3-3.13.12/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.00 seconds)</pre>
