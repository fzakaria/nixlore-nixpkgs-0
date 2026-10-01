From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zeroc-ice
Date: Thu, 01 Oct 2026 02:48:03 +0000
Message-ID: <568863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568863
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```console
$ nix repl --file "<nixpkgs>"
Nix 2.35.2
Type :? for help.
Loading installable ''...
Added 28490 variables.
AAAAAASomeThingsFailToEvaluate, AMB-plugins, ArchiSteamFarm, AusweisApp2, CHOWTapeModel, ChowCentaur, ChowKick, ChowPhaser, CoinMP, CuboCore, DisnixWebService, EBTKS, EmptyEpsilon, FIL-plugins, Fabric, LAStools, LASzip, LASzip2, LPCNet, LibreArp
... and 28470 more; view with :ll
nix-repl> :b zeroc-ice
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347457500

### Relevant log output
```console
copying path '/nix/store/wli1vg7xhv8w0iya2kb9w5wmys9w8k6v-mcpp-zeroc-ice-2.7.2.20' from 'https://cache.nixos.org'...
copying path '/nix/store/vf1bm9y1xld3knjk01wisq777fh7fcjc-source' from 'https://cache.nixos.org'...
copying path '/nix/store/8phnmsh16rs7f6wz8x403ph6s2rrjj5d-python3.14-libpass-1.9.3' from 'https://cache.nixos.org'...
copying path '/nix/store/vbsysf7xrp7m0nal7qlsa7xif12arpx6-lmdb-0.9.36-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/9bds22sd1jcm203xbbh68rhyb7dg6rgv-lmdb-0.9.36-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g48lckn54ml0a59g2vix18qzzw9im08b-python3.14-passlib-1.9.3' from 'https://cache.nixos.org'...
Running phase: unpackPhase
unpacking source archive /nix/store/vf1bm9y1xld3knjk01wisq777fh7fcjc-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j16 SHELL=/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash prefix=/nix/store/hn6arm80a0nkwx6ahfai6wr9v5xaagbp-zeroc-ice-3.7.10 OPTIMIZE=yes USR_DIR_INSTALL=yes LANGUAGES=cpp CONFIGS=shared SKIP=slice2py
making all in cpp
make[1]: Entering directory '/build/source/cpp'
Compiling [x86_64-static] src/Slice/Grammar.cpp
Compiling [x86_64-static] src/Slice/Scanner.cpp
Compiling [x86_64-static] src/Slice/CPlusPlusUtil.cpp
Compiling [x86_64-static] src/Slice/Checksum.cpp
Compiling [x86_64-static] src/Slice/FileTracker.cpp
Compiling [x86_64-static] src/Slice/JavaUtil.cpp
Compiling [x86_64-static] src/Slice/MD5.cpp
Compiling [x86_64-static] src/Slice/MD5I.cpp
Compiling [x86_64-static] src/Slice/PHPUtil.cpp
Compiling [x86_64-static] src/Slice/Parser.cpp
Compiling [x86_64-static] src/Slice/Preprocessor.cpp
Compiling [x86_64-static] src/Slice/Python.cpp
Compiling [x86_64-static] src/Slice/PythonUtil.cpp
Compiling [x86_64-static] src/Slice/Ruby.cpp
Compiling [x86_64-static] src/Slice/RubyUtil.cpp
Compiling [x86_64-static] src/Slice/SliceUtil.cpp
Compiling [x86_64-static] src/Slice/StringLiteralUtil.cpp
Compiling [x86_64-static] src/IceUtil/ConsoleUtil.cpp
src/Slice/Grammar.cpp: In function 'int slice_parse()':
src/Slice/Grammar.cpp:69:25: error: variable 'slice_nerrs' set but not used [-Werror=unused-but-set-variable=]
   69 | #define yynerrs         slice_nerrs
      |                         ^~~~~~~~~~~
src/Slice/Grammar.cpp:1661:9: note: in expansion of macro 'yynerrs'
 1661 | /* The semantic value of the lookahead symbol.  */
      |         ^~~~~~~
Compiling [x86_64-static] src/IceUtil/ConvertUTF.cpp
Compiling [x86_64-static] src/IceUtil/CtrlCHandler.cpp
Compiling [x86_64-static] src/IceUtil/FileUtil.cpp
Compiling [x86_64-static] src/IceUtil/InputUtil.cpp
Compiling [x86_64-static] src/IceUtil/MutexProtocol.cpp
Compiling [x86_64-static] src/IceUtil/Options.cpp
Compiling [x86_64-static] src/IceUtil/OutputUtil.cpp
Compiling [x86_64-static] src/IceUtil/Random.cpp
Compiling [x86_64-static] src/IceUtil/RecMutex.cpp
Compiling [x86_64-static] src/IceUtil/Shared.cpp
Compiling [x86_64-static] src/IceUtil/StringConverter.cpp
Compiling [x86_64-static] src/IceUtil/StringUtil.cpp
Compiling [x86_64-static] src/IceUtil/ThreadException.cpp
Compiling [x86_64-static] src/IceUtil/Time.cpp
Compiling [x86_64-static] src/IceUtil/UUID.cpp
Compiling [x86_64-static] src/IceUtil/Unicode.cpp
Compiling [x86_64-static] src/IceUtil/UtilException.cpp
In file included from src/Slice/Parser.h:9,
                 from src/Slice/Parser.cpp:8:
In member function 'IceUtil::Handle<T>& IceUtil::Handle<T>::operator=(T*) [with T = Slice::DefinitionContext]',
    inlined from 'Slice::Builtin::Builtin(const Slice::UnitPtr&, Kind)' at src/Slice/Parser.cpp:592:26:
include/IceUtil/Handle.h:187:18: error: '((IceUtil::Handle<Slice::DefinitionContext>*)<unknown>)[3].IceUtil::Handle<Slice::DefinitionContext>::IceUtil::HandleBase<Slice::DefinitionContext>.IceUtil::HandleBase<Slice::DefinitionContext>::_ptr' is used uninitialized [-Werror=uninitialized]
  187 |         if(this->_ptr != p)
      |            ~~~~~~^~~~
In member function 'T* IceUtil::HandleBase<T>::operator->() const [with T = Slice::Unit]',
    inlined from 'Slice::ClassDecl::ClassDecl(const Slice::ContainerPtr&, const std::string&, bool, bool)' at src/Slice/Parser.cpp:3652:28:
include/IceUtil/Handle.h:32:13: error: '((const IceUtil::HandleBase<Slice::Unit>*)<unknown>)[2].IceUtil::HandleBase<Slice::Unit>::_ptr' is used uninitialized [-Werror=uninitialized]
   32 |         if(!_ptr)
      |             ^~~~
Linking [x86_64-static] lib64/libIceUtil.a
cc1plus: all warnings being treated as errors
make[1]: *** [Makefile:25: src/Slice/build/x86_64/static/Grammar.o] Error 1
make[1]: *** Waiting for unfinished jobs....
cc1plus: all warnings being treated as errors
make[1]: *** [Makefile:25: src/Slice/build/x86_64/static/Parser.o] Error 1
make[1]: Leaving directory '/build/source/cpp'
make: *** [Makefile:20: all] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11pre1082427.b4fd65b198c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/4lwdkl1dli9756cpz40s7dlmnn8ribsx-hjb67cb0kfxs6mg78af40d86kw1j6khd-nixpkgs-src-patched`

### Notify maintainers

(none)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568863
