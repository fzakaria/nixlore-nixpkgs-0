From: "durable-vest" <durable-vest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hyprlandPlugins.hy3
Date: Thu, 01 Jan 2026 19:15:26 +0000
Message-ID: <475993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475993
X-GitHub-Login: durable-vest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-shell -p hyprlandPlugins.hy3`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317860276

### Relevant log output
```console
In file included from /build/source/src/Hy3Layout.hpp:32,
                 from /build/source/src/globals.hpp:9,
                 from /build/source/src/dispatchers.cpp:9:
/build/source/src/Hy3Node.hpp:10:10: fatal error: hyprland/src/desktop/Window.hpp: No such file or directory
   10 | #include <hyprland/src/desktop/Window.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /build/source/src/Hy3Layout.hpp:32,
                 from /build/source/src/globals.hpp:9,
                 from /build/source/src/SelectionHook.cpp:4:
/build/source/src/Hy3Node.hpp:10:10: fatal error: hyprland/src/desktop/Window.hpp: No such file or directory
   10 | #include <hyprland/src/desktop/Window.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /build/source/src/Hy3Layout.hpp:32,
                 from /build/source/src/globals.hpp:9,
                 from /build/source/src/main.cpp:9:
/build/source/src/Hy3Node.hpp:10:10: fatal error: hyprland/src/desktop/Window.hpp: No such file or directory
   10 | #include <hyprland/src/desktop/Window.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:149: CMakeFiles/hy3.dir/src/SelectionHook.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/hy3.dir/build.make:79: CMakeFiles/hy3.dir/src/main.cpp.o] Error 1
make[2]: *** [CMakeFiles/hy3.dir/build.make:93: CMakeFiles/hy3.dir/src/dispatchers.cpp.o] Error 1
In file included from /build/source/src/Hy3Layout.hpp:32,
                 from /build/source/src/Hy3Node.cpp:12:
/build/source/src/Hy3Node.hpp:10:10: fatal error: hyprland/src/desktop/Window.hpp: No such file or directory
   10 | #include <hyprland/src/desktop/Window.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:121: CMakeFiles/hy3.dir/src/Hy3Node.cpp.o] Error 1
In file included from /build/source/src/TabGroup.hpp:15,
                 from /build/source/src/TabGroup.cpp:1:
/build/source/src/Hy3Node.hpp:10:10: fatal error: hyprland/src/desktop/Window.hpp: No such file or directory
   10 | #include <hyprland/src/desktop/Window.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:135: CMakeFiles/hy3.dir/src/TabGroup.cpp.o] Error 1
In file included from /build/source/src/Hy3Layout.hpp:32,
                 from /build/source/src/Hy3Layout.cpp:20:
/build/source/src/Hy3Node.hpp:10:10: fatal error: hyprland/src/desktop/Window.hpp: No such file or directory
   10 | #include <hyprland/src/desktop/Window.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:107: CMakeFiles/hy3.dir/src/Hy3Layout.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

https://github.com/NixOS/nixpkgs/pull/475077#issuecomment-3696907649

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/somerandomguy0000000/.config/nix/nix.conf:/home/somerandomguy0000000/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/somerandomguy0000000/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/somerandomguy0000000/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/somerandomguy0000000/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/m7fmmz7p9c4v9vzr90blpncqbc1nc4zr-lix-2.93.3/share`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers

@aacebedo @johnrtitor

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475993
