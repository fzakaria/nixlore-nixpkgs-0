From: "Drazape" <Drazape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/fileSystems: Populates fstab instead of mount units
Date: Sat, 14 Mar 2026 11:53:24 +0000
Message-ID: <499807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499807
X-GitHub-Login: Drazape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

> For tooling, writing mount units should be preferred over editing `/etc/fstab`.

— [`systemd.mount(5)#fstab`](https://man.archlinux.org/man/systemd.mount.5#FSTAB)

The `fileSystems` option currently populates `/etc/fstab` instead of directly creating systemd mount units.
Even if we avoid `fileSystems` and use `systemd.mounts`, we get the error: `No device specified for mount point ‘/’`

### Steps to reproduce

#### Using `fileSystems`
1. Use `fileSystems` manually or from the automatically generated `hardware-configuration.nix`
2. Notice that `/etc/fstab` is populated and consequently, the mount units created from it are dynamically generated

#### Using `systemd.mounts`
1. Remove the `fileSystems` configuration
2. Add the `systemd.mounts` configuration
3. Rebuild
4. Get the error: `No device specified for mount point ‘/’`

### Expected behaviour

Either the `fileSystems` option should directly make systemd mount units, or what I prefer is to allow the use of `systemd.mounts` for configuration of the file-systems

### Screenshots

_No response_

### Relevant log output
```console
building the system configuration...
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-Monster-26.05.20260312.fe416aa'
         whose name attribute is located at /nix/store/mwcrzj9jvaynxp7qdv6cijl2sid61bbk-source/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-Monster-26.05.20260312.fe416aa'
         at /nix/store/mwcrzj9jvaynxp7qdv6cijl2sid61bbk-source/nixos/modules/system/activation/top-level.nix:64:7:
           63|       passAsFile = [ "extraDependencies" ];
           64|       buildCommand = systemBuilder;
             |       ^
           65|

       … while evaluating the option `environment.etc.fstab.source':

       … while evaluating definitions from `/nix/store/mwcrzj9jvaynxp7qdv6cijl2sid61bbk-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.fstab.text':

       … while evaluating definitions from `/nix/store/mwcrzj9jvaynxp7qdv6cijl2sid61bbk-source/nixos/modules/tasks/filesystems.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: No device specified for mount point ‘/home’.
```
### Additional context

In the log, the `systemd.mount` option was correctly configured

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260312.fe416aa`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.3`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/mwcrzj9jvaynxp7qdv6cijl2sid61bbk-source`

### Notify maintainers

@nikstur @ElvishJerricco @msanft

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499807
