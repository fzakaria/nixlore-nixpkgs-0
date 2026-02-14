From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: folly (x86_64-darwin)
Date: Sat, 14 Feb 2026 18:13:30 +0000
Message-ID: <490461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490461
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

At nixpkgs master (dd52ca92b46ba8555bdef53f5e2ff47c55054ba4), on darwin, run `nix-build -A folly --system x86_64-darwin`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321272916/nixlog/2

### Relevant log output
```console
[806/1314] Building CXX object CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o
FAILED: [code=1] CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o 
/nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_CONTEXT_DYN_LINK -DBOOST_CONTEXT_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DBOOST_THREAD_DYN_LINK -DBOOST_THREAD_NO_LIB -DFMT_SHARED -DFOLLY_XLOG_STRIP_PREFIXES=\"/nix/var/nix/builds/nix-19088-2455613284/source:/nix/var/nix/builds/nix-19088-2455613284/source/build\" -DGFLAGS_IS_A_DLL=0 -DGLOG_USE_GFLAGS -DGLOG_USE_GLOG_EXPORT -DGTEST_LINKED_AS_SHARED_LIBRARY=1 -D_GNU_SOURCE -D_REENTRANT -I/nix/var/nix/builds/nix-19088-2455613284/source -I/nix/var/nix/builds/nix-19088-2455613284/source/build -I/nix/store/vbngyvlrkmhs9m3z9v2l86zi2igwn97s-libiberty-15.2.0-dev/include/libiberty -O3 -DNDEBUG -g -Wall -Wextra -O3 -std=gnu++20 -arch x86_64 -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -g -finput-charset=UTF-8 -fsigned-char -Wall -Wno-deprecated -Wno-deprecated-declarations -Wno-sign-compare -Wno-unused -Wuninitialized -Wunused-label -Wunused-result -Wno-noexcept-type -Wno-nullability-completeness -Wno-inconsistent-missing-override -faligned-new -fopenmp -MD -MT CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o -MF CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o.d -o CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o -c /nix/var/nix/builds/nix-19088-2455613284/source/folly/test/MemsetBenchmark.cpp
/nix/var/nix/builds/nix-19088-2455613284/source/folly/test/MemsetBenchmark.cpp:44:20: error: invalid alignment value
   44 |   __asm__ volatile(".align 64\n");
      |                    ^
<inline asm>:1:9: note: instantiated into assembly here
    1 |         .align 64
      |                ^
/nix/var/nix/builds/nix-19088-2455613284/source/folly/test/MemsetBenchmark.cpp:44:20: error: invalid alignment value
   44 |   __asm__ volatile(".align 64\n");
      |                    ^
<inline asm>:1:9: note: instantiated into assembly here
    1 |         .align 64
      |                ^
error: cannot encode offset of relocations; object file too large
3 errors generated.
```
### Additional context

Not hydra-exclusive: I can't build on the community builder for the same reason.

Seems different from #490460.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/64ba6nl169cishw3gq4s9mkwg27p8560-source`

### Notify maintainers

@pierreis @emilazy @techknowlogick @lf-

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490461
