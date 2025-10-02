From: "cedric-lamalle" <cedric-lamalle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libvirt
Date: Thu, 02 Oct 2025 11:31:40 +0000
Message-ID: <447972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447972
X-GitHub-Login: cedric-lamalle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

After updating nixpks to the commit ee4cd98afba682ca27242f2d7fdbd8583f6ef51a: 

• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/647e5c14cbd5067f44ac86b74f014962df460840?narHash=sha256-JVZl8NaVRYb0%2B381nl7LvPE%2BA774/dRpif01FKLrYFQ%3D' (2025-09-28)
  → 'github:nixos/nixpkgs/ee4cd98afba682ca27242f2d7fdbd8583f6ef51a?narHash=sha256-s%2B0wBPx9FAphKv8BYRN7OLCiZkiK1Dc8ebbCzczI9S8%3D' (2025-10-01)

`libvirt` fails to build because of a missing file: `./cmd/zarcsummary`

Here is the full stack trace:

error: builder for '/nix/store/cc6lqjyzg2zph97n5xcmx1z0dv0yvrvz-zfs-user-2.3.4.drv' failed with exit code 1;
       last 8 log lines:
       > Using udevCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2k04f50dly68ismdjgqxl7dmscx9a53v-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/arr60xb0ivwxpkfb28s994b6wvqnc2bc-fix_llvm-21_-wuninitialized-const-pointer_warning.patch
       > patching file config/kernel-blkdev.m4
       > substitute(): ERROR: file './cmd/zarcsummary' does not exist
       For full logs, run:
         nix log /nix/store/cc6lqjyzg2zph97n5xcmx1z0dv0yvrvz-zfs-user-2.3.4.drv
error: 1 dependencies of derivation '/nix/store/qmsc9pqn8a1yz39p3wl17vnrnr5706ib-libvirt-11.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wnqfgl1ng2wp25md3r8igl0w1qisy9zs-minikube-1.37.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1w0spz4qrwx2qj1gywcdvbsn74lvc509-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4y867jlpaz6c0dba7wavxsm0m36iwmli-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/910sjy2vv1s4v245w2q5nrn3fdlza9mq-minikube-1.37.0-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hgn5bbzm8c8rgxldzl4x7zspx6s08920-home-manager-generation.drv' failed to build


### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/308595769

### Relevant log output

```console
Build ID: 	308595769
Status: 	Scheduled to be built
System: 	x86_64-linux
Nix name: 	libvirt-11.7.0
Part of: 	evaluation 1818994
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8-arch3-1, EndeavourOS, noversion, 2025.03.19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.27.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/j1sqfmwbwh1wgnjw1g5ihljqdihvp0fq-nixpkgs/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/447972
