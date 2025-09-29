From: "maquefel2" <maquefel2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pkgs/os-specific/linux/kernel/manual-config.nix: Image not found if compression options set in kernel config
Date: Mon, 29 Sep 2025 08:46:47 +0000
Message-ID: <447117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447117
X-GitHub-Login: maquefel2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Currently if we set in config any enable compression option like KERNEL_GZIP (defconfig for RISC-V sets it by the way) and our kernelConf.target if simply "Image". This results in:

```
 *** Missing file: arch/riscv/boot/Image.gz
 *** You need to run "make" before "make install".
``` 

This happens because we aren't doing `make` or `make all` for kernel but:
```
make KBUILD_BUILD_VERSION=1-NixOS Image vmlinux modules dtbs
```
Instead so Image.gz indeed is not being produced.

Same issues with kernel:

```
make Image
make install
```

will produce same error, but i am pretty sure it's not a kernel bug.

### Steps to reproduce

providing flake and config:

[flake.nix.txt](https://github.com/user-attachments/files/22592713/flake.nix.txt)
[kernel-config.txt](https://github.com/user-attachments/files/22592641/kernel-config.txt)

```
# nix build .#linux-kernel
```


### Expected behaviour

Image is still produced and installed despite compression options.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Moreover if we do something like:

```
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 2f1abf1f99c9..3fe771e98ef0 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -174,6 +174,26 @@ lib.makeOverridable (
           rust-bindgen
         ];
 
+        extensionMap = {
+          KERNEL_GZIP = "gz";
+          KERNEL_BZIP2 = "bz2";
+          KERNEL_LZMA = "lzma";
+          KERNEL_XZ = "xz";
+          KERNEL_LZO = "lzo";
+          KERNEL_LZ4 = "lz4";
+          KERNEL_ZSTD = "zstd";
+        };
+
+        enabledOption = lib.lists.findFirst
+          (opt: config.isYes opt)
+          null
+          (lib.attrNames extensionMap);
+
+        kernelExtension =
+          if enabledOption != null then
+            extensionMap.${enabledOption}
+          else
+            "";
       in
       (optionalAttrs isModular {
         outputs = [
@@ -190,6 +210,7 @@ lib.makeOverridable (
             kernelPatches
             configfile
             moduleBuildDependencies
+            kernelExtension
             stdenv
             ;
           inherit
@@ -328,6 +349,7 @@ lib.makeOverridable (
           kernelConf.target
           "vmlinux" # for "perf" and things like that
         ]
+        ++ optional (builtins.stringLength kernelExtension != 0) "Image.${kernelExtension}"
         ++ optional isModular "modules"
         ++ optionals buildDTBs [
           "dtbs"
```

to include actual target will still fail later cause Image artifact is expected by kernelConf.target.

May be it's worth to drop complicated make with targets and invoke `make` or `make all` and then install needed files specifying explicit target `make modules_install`, `make dtbs_install` and `cp arch/$ARCH/boot/Image $out`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.9-gentoo-x86_64, Gentoo, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `"nixos-25.05-25.05, nixpkgs-25.05"`
 - nixpkgs: `/nix/store/da3q0zc08x250c01gdxvjahgfrmkw52w-nixpkgs-25.05/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/447117
