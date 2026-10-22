From: "michal-klodner" <michal-klodner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: virtiofsd error when building image
Date: Thu, 22 Oct 2026 14:38:38 +0000
Message-ID: <577406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577406
X-GitHub-Login: michal-klodner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Version: After 2.34 (35+) or with calling nix-channel --update

Environment: official Docker image nixos/nix, aarch64: nix-build called in container

Log:
```
...
created 195 symlinks in user environment
building '/nix/store/wf7vgmawggp5x89iphfgs9hqmhskda6b-docker-layer-XXX.drv'...
structuredAttrs is enabled
Formatting './image/disk-image.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16
[2026-10-22T10:52:53Z ERROR virtiofsd] Failed to create internal filesystem representation: Operation not permitted (os error 1)
[2026-10-22T10:52:53Z ERROR virtiofsd] Failed to create internal filesystem representation: Operation not permitted (os error 1)
qemu-system-aarch64: -chardev socket,id=store,path=virtio-store.sock: Failed to connect to 'virtio-store.sock': Connection refused
error: Cannot build '/nix/store/wf7vgmawggp5x89iphfgs9hqmhskda6b-docker-layer-XXX.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8j56fiwh5pbk4gzrmacbhmk4kvi46kw0-docker-layer-XXX
error: Cannot build '/nix/store/vdfgg9pl4s3hd6x9biy26a9zrhrdhgam-docker-image-XXX.tar.gz.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j7km6q77ksr8fsf5hnj8rxig6aiz79km-docker-image-XXX.tar.gz

```

Until recent version of nixos/nix container image and/or nixpkgs the build worked.





### Steps to reproduce

Running the nix-build inside the container:

```
docker run -it --device /dev/kvm \
               -v $(pwd)/build-oci:/tmp/build \
               -w /tmp/build nixos/nix:2.34.8 \
               ./build.sh
```

build.sh:
```
nix-channel --update
nix-build oci-instance.nix
```

In my oci-instance.nix the affected command is **pkgs.dockerTools.buildImage**

The presence of the even empty clause **runAsRoot** makes the build fail
```
  pkgs.dockerTools.buildImage {
    name = "XXX";
    tag = "latest";

    runAsRoot = ''
      '';
  };
```
After all image packages are built if fails on creating image layer.

Whole project source:
https://codeberg.org/node9/fediverse.nix.img

### Minimal reproducer

```nix

```

### Expected behaviour


Image builds.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-info: command not found

(run in the official container before nix-build)

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/577406
