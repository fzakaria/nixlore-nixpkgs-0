From: "kieeps" <kieeps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: faugus-launcher: Cannot run /sbin/ldconfig
Date: Sun, 01 Feb 2026 07:48:48 +0000
Message-ID: <485863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485863
X-GitHub-Login: kieeps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

i tried running faugus to install battle.net, the installation goes through but as soon as i try to run battle.net i get this:

```
PROTONFIXES_DISABLE=1 FAUGUS_LOG='battlenet' GAMEID=battlenet WINEPREFIX='/home/kieeps/Faugus/battlenet' PROTONPATH=proton-EM-10.0-33 WINE_SIMULATE_WRITECOPY=1 '/nix/store/20dd1qs0fvz208pz1gj4qw75jclzg21r-umu-launcher-1.3.0/bin/umu-run' '/home/kieeps/Faugus/battlenet/drive_c/Program Files (x86)/Battle.net/Battle.net.exe'
UMU-Launcher is up to date.
Components are up to date.
INFO: umu-launcher version 1.3.0 (3.13.9 (main, Oct 14 2025, 13:52:31) [GCC 14.3.0])
INFO: steamrt3 is up to date
pressure-vessel-wrap[74877]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[74877]: W: Using libGLX_mesa.so.0 from provider system for some but not all architectures! Will take /usr/share/drirc.d from provider.
pressure-vessel-wrap[74877]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[74877]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pv-adverb[74910]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[74910]: W: Recovering by keeping our previous LD_LIBRARY_PATH
ProtonFixes[74936] WARN: Skipping fix execution. We are probably running a unit test.
Proton: /home/kieeps/Faugus/battlenet/drive_c/Program Files (x86)/Battle.net/Battle.net.exe
Proton: Executable a unix path, launching with /unix option.
wineserver: NTSync up and running!
```

i ran it with this: `UMU_NO_RUNTIME=1 UMU_LOG=1 PROTON_LOG=1` with some different Proton flavors to try and produce something usefull



[faugus-protonem.log](https://github.com/user-attachments/files/24989829/faugus-protonem.log)

[faugus-protonge.log](https://github.com/user-attachments/files/24989830/faugus-protonge.log)

[faugus-protonumu.log](https://github.com/user-attachments/files/24989837/faugus-protonumu.log)

i did try the faugus flatpak and everything works fine there....as fine as flatpak can be 😅

### Steps to reproduce

1. Install faugus-launcher
2. Run faugus-launcher
3. Install battle.net
4. Run battle.net



### Expected behaviour

Battle.net should start

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1-zen1, NixOS, 26.05 (Yarara), 26.05pre913981.7d853e518814`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/na3c1fyyrx4p91j39dv8zspx926zdjaq-nixos/nixos`



### Notify maintainers

@RoGreat 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485863
