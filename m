From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: celestegame (withEverest = true): Unable to load shared library 'fmodstudio' or one of its dependencies
Date: Sun, 01 Feb 2026 09:06:41 +0000
Message-ID: <485874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485874
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The package `celestegame.override { withEverest = true; }` builds fine, but `result/bin/Celeste` crashes after the splash due to this error:

errorLog.txt
```
System.DllNotFoundException: Unable to load shared library 'fmodstudio' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable: 
/nix/store/gzmpwgmvflsnndsjnbwddqb9y2mcpnbx-celeste-unwrapped-1.4.0.0/lib/Celeste/piton-runtime/shared/Microsoft.NETCore.App/8.0.23/fmodstudio.so: cannot open shared object file: No such file or directory
/nix/store/gzmpwgmvflsnndsjnbwddqb9y2mcpnbx-celeste-unwrapped-1.4.0.0/lib/Celeste/fmodstudio.so: cannot open shared object file: No such file or directory
/nix/store/gzmpwgmvflsnndsjnbwddqb9y2mcpnbx-celeste-unwrapped-1.4.0.0/lib/Celeste/piton-runtime/shared/Microsoft.NETCore.App/8.0.23/libfmodstudio.so: cannot open shared object file: No such file or directory
/nix/store/gzmpwgmvflsnndsjnbwddqb9y2mcpnbx-celeste-unwrapped-1.4.0.0/lib/Celeste/libfmodstudio.so: cannot open shared object file: No such file or directory
libfmod.so.10: cannot enable executable stack as shared object requires: Invalid argument
/nix/store/gzmpwgmvflsnndsjnbwddqb9y2mcpnbx-celeste-unwrapped-1.4.0.0/lib/Celeste/piton-runtime/shared/Microsoft.NETCore.App/8.0.23/fmodstudio: cannot open shared object file: No such file or directory
/nix/store/gzmpwgmvflsnndsjnbwddqb9y2mcpnbx-celeste-unwrapped-1.4.0.0/lib/Celeste/fmodstudio: cannot open shared object file: No such file or directory
/nix/store/gzmpwgmvflsnndsjnbwddqb9y2mcpnbx-celeste-unwrapped-1.4.0.0/lib/Celeste/piton-runtime/shared/Microsoft.NETCore.App/8.0.23/libfmodstudio: cannot open shared object file: No such file or directory
/nix/store/gzmpwgmvflsnndsjnbwddqb9y2mcpnbx-celeste-unwrapped-1.4.0.0/lib/Celeste/libfmodstudio: cannot open shared object file: No such file or directory

   at FMOD.Studio.System.FMOD_Studio_System_Create(IntPtr& studiosystem, UInt32 headerversion)
   at FMOD.Studio.System.create(System& studiosystem)
   at Celeste.Audio.Init() in Celeste.Mod.mm/Patches/Audio.cs:line 66
   at Celeste.GameLoader.LoadThread() in Celeste.Mod.mm/Patches/GameLoader.cs:line 87
   at Celeste.RunThread.RunThreadWithLogging(Action method) in Celeste.Mod.mm/Patches/RunThread.cs:line 39
```
After bisecting, the error was introduced by #479279. Because this is a PR for merging staging-next, it is hard for me to investigate.

Currently quick Google search results of this error message leads me to think that this is a problem due to new security requirements of glibc 2.41 (#479279 updated glibc from 2.40 to 2.42). See e.g. conda-forge/pytorch-cpu-feedstock#350 and [archlinux/packaging/packages/glibc#19](https://gitlab.archlinux.org/archlinux/packaging/packages/glibc/-/issues/19).

### Steps to reproduce

.

### Expected behaviour

.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I am the maintainer of this package, but currently my schedule is a bit tight for deep investigation. I am just opening this issue for now so that people know about this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.119, NixOS, 25.11 (Xantusia), 25.11.20251213.28bb483`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ulysses/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ulysses/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/ulysses/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ulysses/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ulysses/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - nixpkgs: `/nix/store/iw28mqm7gwayj2apv2jqdi95mpsrrjzx-source`

### Notify maintainers

@UlyssesZh (myself).

CC @rhelmot (may be of interest)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485874
