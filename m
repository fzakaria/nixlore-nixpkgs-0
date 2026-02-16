From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.ppc64-elfv1.clangStdenv.cc: Can't find correct ld
Date: Mon, 16 Feb 2026 06:11:54 +0000
Message-ID: <490944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490944
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

(I'll prolly have to look into this myself, but feel free to chime in with suggestions if you want)

---

https://matrix.to/#/!ayCRiZriCVtuCUpeLp:nixos.org/$Ldj2R8GYOhnW9AjLp3pJ0igbbsa-ol3yDXwi-BmPWFo?via=nixos.org&via=matrix.org&via=tchncs.de

> i'm failing in `pkgsCross.ppc64-elfv1.capnproto` with `pkgsCross.ppc64-elfv1.clangStdenv.cc` being non-functional.
>
> ```
> capnproto> -- Check for working CXX compiler: /nix/store/dw2m30ah26gl0rkxk585v85j5lh6sw8s-powerpc64-unknown-linux-gnuabielfv1-clang-wrapper-21.1.7/bin/powerpc64-unknown-linux-gnuabielfv1-clang++ - broken
> [...]
> capnproto>     Building CXX object CMakeFiles/cmTC_abe92.dir/testCXXCompiler.cxx.o
> capnproto>     /nix/store/dw2m30ah26gl0rkxk585v85j5lh6sw8s-powerpc64-unknown-linux-gnuabielfv1-clang-wrapper-21.1.7/bin/powerpc64-unknown-linux-gnuabielfv1-clang++   -std=c++20  -MD -MT CMakeFiles/cmTC_abe92.dir/testCXXCompiler.cxx.o -MF CMakeFiles/cmTC_abe92.dir/testCXXCompiler.cxx.o.d -o CMakeFiles/cmTC_abe92.dir/testCXXCompiler.cxx.o -c /build/source/build/CMakeFiles/CMakeScratch/TryCompile-idO2pp/testCXXCompiler.cxx
> [with -v added to clang shows its internal invocations]
> capnproto>      "ld" --hash-style=gnu --eh-frame-hdr -m elf64ppc 
> capnproto>     clang++: error: unable to execute command: posix_spawn failed: No such file or directory
> capnproto>     clang++: error: linker command failed with exit code 1 (use -v to see invocation)
> ```
> (same error on nixpkgs master FWIW)

> i think the issue is that we fix up the target triplet for clang [in the cc-wrapper] by passing `-target powerpc64-unknown-linux-gnu`, but don't have a `powerpc64-unknown-linux-gnu-ld` in `clangStdenv.cc.bintools`. only a `powerpc64-unknown-linux-gnuabielfv1-ld`… _guh_

> `-fuse-ld=<full path to corresponding bintools wrapper>/bin/<original target triplet>-ld` works… anything against throwing this into the `General clang support` section somehow?

> "if doing cross cross and \<new target triplet>-ld doesn't exist, add the above flag"

> or it might be time to look deeper into clang and figure out how to make it just accept our full triplets like GCC does, instead of requiring all this song-and-dance. but big scary code base…

### Steps to reproduce

`pkgsCross.ppc64-elfv1.capnproto`

### Expected behaviour

`pkgsCross.ppc64-elfv1.clangStdenv.cc` can link executables.

### Screenshots

_No response_

### Relevant log output
```console
-- Check for working CXX compiler: /nix/store/q8i05bmmn0wi1xkfnygdxx9lb6z25vmd-powerpc64-unknown-linux-gnuabielfv1-clang-wrapper-21.1.8/bin/powerpc64-unknown-linux-gnuabielfv1-clang++
-- Check for working CXX compiler: /nix/store/q8i05bmmn0wi1xkfnygdxx9lb6z25vmd-powerpc64-unknown-linux-gnuabielfv1-clang-wrapper-21.1.8/bin/powerpc64-unknown-linux-gnuabielfv1-clang++ - broken
CMake Error at /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/CMakeTestCXXCompiler.cmake:73 (message):
  The C++ compiler

    "/nix/store/q8i05bmmn0wi1xkfnygdxx9lb6z25vmd-powerpc64-unknown-linux-gnuabielfv1-clang-wrapper-21.1.8/bin/powerpc64-unknown-linux-gnuabielfv1-clang++"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-aFfr0O'
    
    Run Build Command(s): /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/bin/cmake -E env VERBOSE=1 /nix/store/vbah5c4rzy1q1hbqhginyxjhj8d4dj8j-gnumake-4.4.1/bin/make -f Makefile cmTC_3c4c4/fast
    /nix/store/vbah5c4rzy1q1hbqhginyxjhj8d4dj8j-gnumake-4.4.1/bin/make  -f CMakeFiles/cmTC_3c4c4.dir/build.make CMakeFiles/cmTC_3c4c4.dir/build
    make[1]: Entering directory '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-aFfr0O'
    Building CXX object CMakeFiles/cmTC_3c4c4.dir/testCXXCompiler.cxx.o
    /nix/store/q8i05bmmn0wi1xkfnygdxx9lb6z25vmd-powerpc64-unknown-linux-gnuabielfv1-clang-wrapper-21.1.8/bin/powerpc64-unknown-linux-gnuabielfv1-clang++   -std=c++20  -MD -MT CMakeFiles/cmTC_3c4c4.dir/testCXXCompiler.cxx.o -MF CMakeFiles/cmTC_3c4c4.dir/testCXXCompiler.cxx.o.d -o CMakeFiles/cmTC_3c4c4.dir/testCXXCompiler.cxx.o -c /build/source/build/CMakeFiles/CMakeScratch/TryCompile-aFfr0O/testCXXCompiler.cxx
    Linking CXX executable cmTC_3c4c4
    /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_3c4c4.dir/link.txt --verbose=1
    clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
    clang++: error: unable to execute command: posix_spawn failed: No such file or directory
    clang++: error: linker command failed with exit code 1 (use -v to see invocation)
    /nix/store/q8i05bmmn0wi1xkfnygdxx9lb6z25vmd-powerpc64-unknown-linux-gnuabielfv1-clang-wrapper-21.1.8/bin/powerpc64-unknown-linux-gnuabielfv1-clang++ -std=c++20  CMakeFiles/cmTC_3c4c4.dir/testCXXCompiler.cxx.o -o cmTC_3c4c4
    make[1]: *** [CMakeFiles/cmTC_3c4c4.dir/build.make:103: cmTC_3c4c4] Error 1
    make[1]: Leaving directory '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-aFfr0O'
    make: *** [Makefile:134: cmTC_3c4c4/fast] Error 2
```
### Additional context

We supply a different `-target` flag to Clang in the CC wrapper when we're targeting powerpc64. We use `powerpc64-unknown-linux-gnuabielfv[1,2]` triplets to specify the ELF ABI version that glibc should use, while Clang only supports `powerpc64-unknown-linux-gnu` + `-mabi` flag for the ABI version.

We could hack around more in the cc-wrapper to specifically handle this and pass an extra `-fuse-ld=<full path to corresponding bintools wrapper>/bin/<original target triplet>-ld`. But digging into Clang/LLVM and adding support for these target triplets is the more correct way…

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 25.11 (Xantusia), 25.11.5198.e576e3c9cf9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/puna/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/puna/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/puna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/puna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/puna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/7j4ra439bab19nxjbdpd54pxcrhxzapr-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf:/nix/store/7j4ra439bab19nxjbdpd54pxcrhxzapr-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hpy2frfbn8azc3819gy889pfxfblvicq-lix-2.94.0/share`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-25.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

cc-wrapper: None AFAICT?
clang: @NixOS/llvm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490944
