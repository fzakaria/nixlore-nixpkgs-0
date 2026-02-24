From: "jfietz" <jfietz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tiledb
Date: Tue, 24 Feb 2026 02:40:46 +0000
Message-ID: <493531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493531
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Running aarch64-darwin, installed f3d through home-manager.

tiledb is failing to build on Darwin as the patch no longer applies:


### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

https://hydra.nixos.org/build/179531568

### Relevant log output

```console
building the system configuration...
warning: Git tree '/Users/jonasfietz/.config/nixos' is dirty
error: Cannot build '/nix/store/nzkw5lg5z72lh46h5aw84pbznfxrn085-tiledb-2.30.0.drv'.
      Reason: builder failed with exit code 1.
      Output paths:
        /nix/store/qj4qa9p50bf4v6fvg1gzrl3az1gxgafw-tiledb-2.30.0
      Last 16 log lines:
      > Running phase: unpackPhase
      > unpacking source archive /nix/store/5jz2xdqwqp9vic7svidnq9m944hkqdc1-source
      > source root is source
      > Running phase: patchPhase
      > applying patch /nix/store/vvrwg2fnwmi6qsfanh3zyq5j694vp38w-ge:qcnerate_embedded_data_header.patch
      > can't find file to patch at input line 3
      > Perhaps you used the wrong -p or --strip option?
      > The text leading up to this was:
      > --------------------------
      > |--- a/tiledb/sm/misc/generate_embedded_data_header.script.cmake
      > |+++ b/tiledb/sm/misc/generate_embedded_data_header.script.cmake
      > --------------------------
      > File to patch:
      > Skip this patch? [y]
      > Skipping patch.
      > 1 out of 1 hunk ignored
      For full logs, run:
        nix log /nix/store/nzkw5lg5z72lh46h5aw84pbznfxrn085-tiledb-2.30.0.drv
error: Cannot build '/nix/store/0cbsivm5619nfjsc47rhy1qy73q0cf7d-pdal-2.9.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/97j2hwbdriyznyhh1p0i9dw2yycgyp7y-pdal-2.9.3
error: Cannot build '/nix/store/xj60qrivkxh7kamryknn38nn5rd7ca08-vtk-9.5.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sxa2jkcbkvh60civf17jr84b9p7c4n8y-vtk-9.5.2
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493531
