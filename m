From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zluda
Date: Tue, 06 Jan 2026 14:24:23 +0000
Message-ID: <477451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477451
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix shell nixpkgs#zluda`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318347484

### Relevant log output
```console
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/initializer_list:101:5: note: template argument deduction/substitution failed:
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/ADL.h:36:20: note:   'llvm::SmallVector<llvm::Init*, 0>' is not derived from 'std::initializer_list<_Tp>'
     36 |     -> decltype(end(std::forward<RangeT>(range))) {
        |                 ~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h: In instantiation of 'llvm::SmallVector<T, N>::~SmallVector() [with T = llvm::Init*; unsigned int N = 4]':
  /build/source/ext/llvm-project/llvm/include/llvm/TableGen/Record.h:2250:51:   required from here
   2250 |   explicit RecordResolver(Record &R) : Resolver(&R) {}
        |                                                   ^
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h:1206:31: error: 'class llvm::SmallVector<llvm::Init*, 4>' has no member named 'begin'
   1206 |     this->destroy_range(this->begin(), this->end());
        |                         ~~~~~~^~~~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h:1206:46: error: 'class llvm::SmallVector<llvm::Init*, 4>' has no member named 'end'
   1206 |     this->destroy_range(this->begin(), this->end());
        |                                        ~~~~~~^~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h: In instantiation of 'llvm::SmallVector<T, N>::~SmallVector() [with T = char; unsigned int N = 256]':
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallString.h:29:3:   required from here
     29 |   SmallString() = default;
        |   ^~~~~~~~~~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h:1206:31: error: 'class llvm::SmallVector<char, 256>' has no member named 'begin'
   1206 |     this->destroy_range(this->begin(), this->end());
        |                         ~~~~~~^~~~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h:1206:46: error: 'class llvm::SmallVector<char, 256>' has no member named 'end'
   1206 |     this->destroy_range(this->begin(), this->end());
        |                                        ~~~~~~^~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallString.h: In instantiation of 'llvm::StringRef llvm::SmallString<InternalLen>::str() const [with unsigned int InternalLen = 256]':
  /build/source/ext/llvm-project/llvm/include/llvm/TableGen/StringToOffsetTable.h:48:42:   required from here
     48 |     AggregateString = std::string(Str.str());
        |                                   ~~~~~~~^~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallString.h:261:50: error: 'const class llvm::SmallString<256>' has no member named 'data'
    261 |   StringRef str() const { return StringRef(this->data(), this->size()); }
        |                                            ~~~~~~^~~~
  make[3]: *** [utils/TableGen/CMakeFiles/obj.LLVMTableGenCommon.dir/build.make:93: utils/TableGen/CMakeFiles/obj.LLVMTableGenCommon.dir/CodeGenIntrinsics.cpp.o] Error 1
  make[3]: *** Waiting for unfinished jobs....
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h: In instantiation of 'llvm::SmallVector<T, N>::~SmallVector() [with T = char; unsigned int N = 32]':
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallString.h:29:3:   required from 'bool llvm::detail::to_float(const llvm::Twine&, N&, N (*)(const char*, char**)) [with N = float]'
     29 |   SmallString() = default;
        |   ^~~~~~~~~~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/StringExtras.h:285:26:   required from here
    285 |   return detail::to_float(T, Num, strtof);
        |          ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h:1206:31: error: 'class llvm::SmallVector<char, 32>' has no member named 'begin'
   1206 |     this->destroy_range(this->begin(), this->end());
        |                         ~~~~~~^~~~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h:1206:46: error: 'class llvm::SmallVector<char, 32>' has no member named 'end'
   1206 |     this->destroy_range(this->begin(), this->end());
        |                                        ~~~~~~^~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h: In instantiation of 'llvm::SmallVector<T, N>::~SmallVector() [with T = llvm::SmallVector<llvm::CodeGenIntrinsic::ArgAttribute, 0>; unsigned int N = 7]':
  /build/source/ext/llvm-project/llvm/utils/TableGen/CodeGenIntrinsics.h:27:8:   required from 'constexpr void std::_Destroy(_Tp*) [with _Tp = llvm::CodeGenIntrinsic]'
     27 | struct CodeGenIntrinsic {
        |        ^~~~~~~~~~~~~~~~
  /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/stl_construct.h:212:17:   required from 'void std::_Destroy(_ForwardIterator, _ForwardIterator) [with _ForwardIterator = llvm::CodeGenIntrinsic*]'
    212 |           std::_Destroy(std::__addressof(*__first));
        |           ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
  /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/alloc_traits.h:1045:20:   required from 'void std::_Destroy(_ForwardIterator, _ForwardIterator, allocator<_T2>&) [with _ForwardIterator = llvm::CodeGenIntrinsic*; _Tp = llvm::CodeGenIntrinsic]'
   1045 |       std::_Destroy(__first, __last);
        |       ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~
  /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:802:15:   required from 'std::vector<_Tp, _Alloc>::~vector() [with _Tp = llvm::CodeGenIntrinsic; _Alloc = std::allocator<llvm::CodeGenIntrinsic>]'
    802 |         std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish,
        |         ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    803 |                       _M_get_Tp_allocator());
        |                       ~~~~~~~~~~~~~~~~~~~~~~
  /build/source/ext/llvm-project/llvm/utils/TableGen/CodeGenIntrinsics.h:162:7:   required from here
    162 | class CodeGenIntrinsicTable {
        |       ^~~~~~~~~~~~~~~~~~~~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h:1206:31: error: 'class llvm::SmallVector<llvm::SmallVector<llvm::CodeGenIntrinsic::ArgAttribute, 0> >' has no member named 'begin'
   1206 |     this->destroy_range(this->begin(), this->end());
        |                         ~~~~~~^~~~~
  /build/source/ext/llvm-project/llvm/include/llvm/ADT/SmallVector.h:1206:46: error: 'class llvm::SmallVector<llvm::SmallVector<llvm::CodeGenIntrinsic::ArgAttribute, 0> >' has no member named 'end'
   1206 |     this->destroy_range(this->begin(), this->end());
        |                                        ~~~~~~^~~
  make[3]: *** [utils/TableGen/CMakeFiles/obj.LLVMTableGenCommon.dir/build.make:121: utils/TableGen/CMakeFiles/obj.LLVMTableGenCommon.dir/IntrinsicEmitter.cpp.o] Error 1
  make[2]: *** [CMakeFiles/Makefile2:6222: utils/TableGen/CMakeFiles/obj.LLVMTableGenCommon.dir/all] Error 2
  make[2]: *** Waiting for unfinished jobs....
  make[1]: *** [CMakeFiles/Makefile2:16145: tools/llvm-config/CMakeFiles/llvm-config.dir/rule] Error 2
  make: *** [Makefile:3972: llvm-config] Error 2

  thread 'main' (1527) panicked at /build/zluda-4-unstable-2025-01-28-vendor/cmake-0.1.51/src/lib.rs:1100:5:

  command did not execute successfully, got: exit status: 2

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
warning: `ptx_parser` (lib) generated 4 warnings (run `cargo fix --lib -p ptx_parser` to apply 4 suggestions)

thread 'main' (50) panicked at xtask/src/main.rs:127:5:
assertion failed: command.status().unwrap().success()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4+1`
 - nixpkgs: `/nix/store/79z053i98cgkhpm20rvmybiwi7bfz7n1-Patched-nixpkgs`

### Notify maintainers

@errnoh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/477451
