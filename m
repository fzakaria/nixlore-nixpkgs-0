From: "jeanlucthumm" <jeanlucthumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.pysilero-vad on aarch64-darwin
Date: Tue, 17 Feb 2026 18:08:58 +0000
Message-ID: <491459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491459
X-GitHub-Login: jeanlucthumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. On aarch64-darwin, run:
```
nix build nixpkgs#python3Packages.pysilero-vad
```

Tested on nixpkgs commit `a82ccc39b39b621151d6732718e3e250109076fa`.

### Can Hydra reproduce this build failure?

Hydra doesn't try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[31/31] Linking CXX shared module pysilero_vad/silero_vad.cpython-313-darwin.so
FAILED: [code=1] pysilero_vad/silero_vad.cpython-313-darwin.so
: && /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang++ -O3 -DNDEBUG -arch arm64 -isysroot /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -bundle -Wl,-headerpad_max_install_names "-Wl,--disable-new-dtags,-rpath,\$ORIGIN/lib" -Xlinker -undefined -Xlinker dynamic_lookup -o pysilero_vad/silero_vad.cpython-313-darwin.so CMakeFiles/silero_vad.dir/src/py_silero_vad.cpp.o  -Wl,-rpath,"\$ORIGIN/lib" -Wl,-rpath,/nix/var/nix/builds/nix-79474-3739438647/tmpn9no9q6f/build/src/ggml/src  src/ggml/src/libggml.0.9.4.dylib  src/ggml/src/libggml-cpu.0.9.4.dylib  src/ggml/src/libggml-base.0.9.4.dylib && :
ld: unknown option: --disable-new-dtags
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel
```

### Additional context

The upstream `CMakeLists.txt` (line 45) hardcodes a Linux-only linker flag:

```cmake
target_link_options(silero_vad PRIVATE "-Wl,--disable-new-dtags,-rpath,$ORIGIN/lib")
```

`--disable-new-dtags` is a GNU ld option that macOS's linker does not support. This was introduced in the 3.2.0 → 3.3.0 update (PR #488912), which was only tested on x86_64-linux.

A fix would be to gate this on Linux in the nixpkgs package expression, e.g.:

```nix
postPatch = lib.optionalString stdenv.isDarwin ''
  substituteInPlace CMakeLists.txt \
    --replace-warn 'target_link_options(silero_vad PRIVATE "-Wl,--disable-new-dtags,-rpath,$ORIGIN/lib")' ""
'';
```

An upstream fix (gating on `NOT APPLE` in CMakeLists.txt) would also be appropriate.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `a82ccc39b39b621151d6732718e3e250109076fa`

### Notify maintainers

@hexa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/491459
