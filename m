From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia-container-toolkit: cannot mount /nix/ path into container anymore
Date: Mon, 08 Sep 2025 15:13:29 +0000
Message-ID: <441227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441227
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

This command worked in 24.11
```
$ docker run --device=nvidia.com/gpu=all --rm -t -v /nix/:/nix/ ubuntu nvidia-smi -L
GPU 0: NVIDIA RTX A4000 (UUID: GPU-4dbac442-32b0-cdd9-7fef-a08f32ebb420)
```

In 25.05 and unstable it fails with:
```
$ docker run --device=nvidia.com/gpu=all --rm -t -v /nix/:/nix/ ubuntu nvidia-smi -L
docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-09-08T17:05:38+02:00" level=info msg="Symlinking /var/lib/docker/overlay2/7a7af2fc77c273cb7c3a76abaa6eb1aba4b9b8106bb35d1e0dcbfe9f1fad5eaf/merged/nix/store/3ib43n43xd2s32dip060n73jscj3ck0l-nvidia-x11-570.153.02-6.12.44/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-09-08T17:05:38+02:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/3ib43n43xd2s32dip060n73jscj3ck0l-nvidia-x11-570.153.02-6.12.44/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /var/lib/docker/overlay2/7a7af2fc77c273cb7c3a76abaa6eb1aba4b9b8106bb35d1e0dcbfe9f1fad5eaf/merged/nix/store/3ib43n43xd2s32dip060n73jscj3ck0l-nvidia-x11-570.153.02-6.12.44/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown.
```


### Steps to reproduce

enable nvidia-container-runtime and docker and execute above commands

### Expected behaviour

command should work as in 24.11

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

24.11:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.94, NixOS, 24.11 (Vicuna), 24.11.719113.50ab793786d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
25.05:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.05 (Warbler), 25.05.809261.7c815e513adb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/a6rh56hwld71hc78cmy8swl267pcqjyb-nixos-25.05/nixos`
```

### Notify maintainers

@ereslibre @ConnorBaker 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441227
