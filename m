From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: flutter apps can't find their dynamic ffi libraries
Date: Sun, 03 Aug 2025 05:01:45 +0000
Message-ID: <430528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430528
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

In flutter apps, when they need to use C code, it seems that they'll generally compile them into .so files and place them somewhere like (in this case, for linux) `build/linux/x64/debug/bundle/lib/`. The app binary, which is one directory up, in `bundle/`, will be run via `flutter run -d linux` and it will find and link with the dynamic libraries in there.

Under nix's flutter, the dynamic libraries wont be found.

When `ffi.DynamicLibrary.open('libflutter_soloud_plugin.so')` is called, we get an error like:
```
[ERROR:flutter/runtime/dart_vm_initializer.cc(40)] Unhandled Exception: Invalid argument(s): Failed to load dynamic library 'libflutter_soloud_plugin.so': libflutter_soloud_plugin.so: cannot open shared object file: No such file or directory
#0      _open (dart:ffi-patch/ffi_dynamic_library_patch.dart:11:43)
#1      new DynamicLibrary.open (dart:ffi-patch/ffi_dynamic_library_patch.dart:22:12)
#2      new SoLoudController._ (package:flutter_soloud/src/bindings/soloud_controller_ffi.dart:15:30)
#3      new SoLoudController (package:flutter_soloud/src/bindings/soloud_controller_ffi.dart:10:64)
#4      new SoLoud._ (package:flutter_soloud/src/soloud.dart:74:23)
#5      SoLoud.instance (package:flutter_soloud/src/soloud.dart:166:41)
#6      SoLoud.instance (package:flutter_soloud/src/soloud.dart)
#7      JukeBox.soloud.<anonymous closure> (package:makos_timer/boring.dart:49:25)
#8      new Future.microtask.<anonymous closure> (dart:async/future.dart:287:40)
#9      _microtaskLoop (dart:async/schedule_microtask.dart:40:21)
#10     _startMicrotaskLoop (dart:async/schedule_microtask.dart:49:5)
```
So how does `ffi.DynamicLibrary.open` usually work and how is it that nix is disrupting this? This was reproduced under nix even without nixos: https://github.com/alnitak/flutter_soloud/issues/241#issuecomment-2868512229

I believe audioplayers also uses c plugins, and that did work (for a while)

### Steps to reproduce

For now I'm just going to give you the whole app I'm developing https://github.com/makoConstruct/timer

You can build with `nix develop` `flutter run -d linux`, then press 1, and space (to create a timer that runs for one second and activate it, which then makes a sound, and the sound library tries to load its so) to trigger the loading of the dynamic library. You'll get the above exception trace.

### Expected behaviour

the flutter ffi/ffigen plugin system should work the same as it does outside of nix

### Additional context

Adding the `lib/` directory to `LD_LIBRARY_PATH`  lets the `.so`s be found (though there are [further problems with missing symbols](https://github.com/alnitak/flutter_soloud/issues/241#issuecomment-3146736551))

Note that the application seems to have no difficulty finding other stuff like the contents of the build/linux/x86/debug/bundle/assets/sounds dir.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 24.11 (Vicuna), 24.11.20250615.daa45f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(mako): `""`
 - nixpkgs: `/nix/store/lscv8an765kraz51axqafgd6i6s8l7ii-source`

### Notify maintainers

@ericdallo @mkg20001 @RossComputerGuy @FlafyDev @hacker1024 @mkg20001 @RossComputerGuy @FlafyDev @hacker1024 @mkg20001 @RossComputerGuy @FlafyDev @hacker1024

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430528
