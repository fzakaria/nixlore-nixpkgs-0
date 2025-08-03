From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lixPackageSets.git.lix
Date: Sun, 03 Aug 2025 16:22:42 +0000
Message-ID: <430689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430689
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A lixPackageSets.git.lix

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/304065404

### Relevant log output

```console
FAILED: lix/libcmd/liblixcmd.so.p/markdown.cc.o 
clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libexpr -Ilix/libfetchers -flto -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -fpch-instantiate-templates -include-pch lix/libcmd/liblixcmd.so.p/precompiled-headers.hh.pch -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++23 -O2 -g -DLIX_UR_COMPILER_UWU -fpch-instantiate-templates -include lix/config.h -Wno-unused-parameter -Wno-deprecated-declarations -Wno-missing-field-initializers -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -DJSON_DISABLE_ENUM_SERIALIZATION=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../lix=lix -fPIC -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -pthread -DBOOST_CONTAINER_DYN_LINK=1 -DBOOST_ALL_NO_LIB -MD -MQ lix/libcmd/liblixcmd.so.p/markdown.cc.o -MF lix/libcmd/liblixcmd.so.p/markdown.cc.o.d -o lix/libcmd/liblixcmd.so.p/markdown.cc.o -c ../lix/libcmd/markdown.cc
../lix/libcmd/markdown.cc:58:10: error: field designator 'cols' does not refer to any field in type 'struct lowdown_opts'
   58 |         .cols = (size_t) std::max(windowWidth - 5, 60),
      |         ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../lix/libcmd/markdown.cc:59:10: error: field designator 'hmargin' does not refer to any field in type 'struct lowdown_opts'
   59 |         .hmargin = 0,
      |         ~^~~~~~~~~~~
../lix/libcmd/markdown.cc:60:10: error: field designator 'vmargin' does not refer to any field in type 'struct lowdown_opts'
   60 |         .vmargin = 0,
      |         ~^~~~~~~~~~~
3 errors generated.
```

### Additional context

I guess the unstable Lix also needs the patch introduced in #413730.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250728.dc96378`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`


### Notify maintainers

@xokdvium @RaitoBezarius @Qyriad @9999years @lf- @alois31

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430689
