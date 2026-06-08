From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zig: zig 0.16 stdenv can't build anything
Date: Mon, 08 Jun 2026 14:12:15 +0000
Message-ID: <529540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529540
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

It seems that zig 0.16 doesn't like the `-Wl,-dynamic-linker=xxx` argument passed by the cc wrapper, and fails with `LldCannotSpecifyDynamicLinkerForSharedLibraries`. I don't know it's nixpkgs's or zig's fault though.

### Steps to reproduce

```bash
nix build nixpkgs#pkgsZig.hello
```

```
error: Cannot build '/nix/store/dq9y1mndzm6slsnvbmwp1p9wdgizyb4g-hello-x86_64-unknown-linux-gnu-2.12.3.drv'.
       Reason: builder failed with exit code 77.
       Output paths:
         /nix/store/h3pfq34ry9vbarw6cpaiq8aq5kh0n6a0-hello-x86_64-unknown-linux-gnu-2.12.3
       Last 25 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
       > Running phase: configurePhase
       > patching script interpreter paths in ./configure
       > ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/sh"
       > configure flags: --disable-dependency-tracking --prefix=/nix/store/h3pfq34ry9vbarw6cpaiq8aq5kh0n6a0-hello-x86_64-unknown-linux-gnu-2.12.3 --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu
       > checking for a BSD-compatible install... /nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/install -c
       > checking whether sleep supports fractional seconds... yes
       > checking filesystem timestamp resolution... 0.01
       > checking whether build environment is sane... yes
       > checking for a race-free mkdir -p... /nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/mkdir -p
       > checking for gawk... gawk
       > checking whether make sets $(MAKE)... yes
       > checking whether make supports nested variables... yes
       > checking xargs -n works... yes
       > checking whether UID '1000' is supported by ustar format... yes
       > checking whether GID '100' is supported by ustar format... yes
       > checking how to create a ustar tar archive... gnutar
       > checking for x86_64-unknown-linux-gnu-gcc... x86_64-unknown-linux-gnu-clang
       > checking whether the C compiler works... no
       > configure: error: in '/build/hello-2.12.3':
       > configure: error: C compiler cannot create executables
       > See 'config.log' for more details
       For full logs, run:
         nix log /nix/store/dq9y1mndzm6slsnvbmwp1p9wdgizyb4g-hello-x86_64-unknown-linux-gnu-2.12.3.drv
```

---

```bash
nix build nixpkgs#pkgsZig.hello-cpp
```

```
error: Cannot build '/nix/store/filr876vw6ajzgq63nni1b8qiv0m5v09-hello-cpp-x86_64-unknown-linux-gnu-26.05.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wwwgnkcwj3pnl3qynq37l9jxdmibffxd-hello-cpp-x86_64-unknown-linux-gnu-26.05
       Last 25 log lines:
       >
       >     Change Dir: '/build/src/build/CMakeFiles/CMakeScratch/TryCompile-1BWOyR'
       >
       >     Run Build Command(s): /nix/store/7a235m7crqbb4h49sak20fqxpw3n7hr0-ninja-1.13.2/bin/ninja -v cmTC_d700e
       >     [1/2] /nix/store/yzc6cb679772zxag1gvjqa89xlqd82y9-x86_64-unknown-linux-gnu-zig-cc-wrapper-0.16.0/bin/x86_64-unknown-linux-gnu-clang    -MD -MT CMakeFiles/cmTC_d700e.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_d700e.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_d700e.dir/testCCompiler.c.o -c /build/src/build/CMakeFiles/CMakeScratch/TryCompile-1BWOyR/testCCompiler.c
       >     [2/2] : && /nix/store/yzc6cb679772zxag1gvjqa89xlqd82y9-x86_64-unknown-linux-gnu-zig-cc-wrapper-0.16.0/bin/x86_64-unknown-linux-gnu-clang   CMakeFiles/cmTC_d700e.dir/testCCompiler.c.o -o cmTC_d700e   && :
       >     FAILED: [code=1] cmTC_d700e
       >     : && /nix/store/yzc6cb679772zxag1gvjqa89xlqd82y9-x86_64-unknown-linux-gnu-zig-cc-wrapper-0.16.0/bin/x86_64-unknown-linux-gnu-clang   CMakeFiles/cmTC_d700e.dir/testCCompiler.c.o -o cmTC_d700e   && :
       >     warning: unable to open library directory '/nix/store/qk46lz5s5ambjpc2nhq0hvrsayr927px-zig-cc-0.16.0/x86_64-unknown-linux-gnu/lib': FileNotFound
       >     error: sub-compilation of compiler_rt failed: failed to resolve compilation config: LldCannotSpecifyDynamicLinkerForSharedLibraries
       >     error: sub-compilation of glibc Scrt1.o failed: failed to resolve compilation config: ObjectFilesCannotSpecifyDynamicLinker
       >     error: sub-compilation of glibc libc_nonshared.a failed: failed to resolve compilation config: LldCannotSpecifyDynamicLinkerForSharedLibraries
       >     error: unable to build glibc shared objects: LldCannotSpecifyDynamicLinkerForSharedLibraries
       >     ninja: build stopped: subcommand failed.
       >
       >
       >
       >
       >
       >   CMake will not be able to correctly generate this project.
       > Call Stack (most recent call first):
       >   CMakeLists.txt:2 (project)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/filr876vw6ajzgq63nni1b8qiv0m5v09-hello-cpp-x86_64-unknown-linux-gnu-26.05.drv
```

---

```bash
echo 'int main() {}' > test.c
# zig 0.15 works as expected
nix run nixpkgs\#zig_0_15 -- cc t.c -o t -Wl,-dynamic-linker=foo
# zig 0.16 fails with LldCannotSpecifyDynamicLinkerForSharedLibraries
nix run nixpkgs\#zig -- cc t.c -o t -Wl,-dynamic-linker=foo
```

```
error: unable to build musl libc_so: LldCannotSpecifyDynamicLinkerForSharedLibraries
error: sub-compilation of libubsan failed: failed to resolve compilation config: LldCannotSpecifyDynamicLinkerForSharedLibraries
error: sub-compilation of compiler_rt failed: failed to resolve compilation config: LldCannotSpecifyDynamicLinkerForSharedLibraries
error: sub-compilation of musl crt1.o failed: failed to resolve compilation config: ObjectFilesCannotSpecifyDynamicLinker
```

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - channels(ddosolitary): `""`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers

@RossComputerGuy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529540
