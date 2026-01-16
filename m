From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: compiler-rt-libc on x86_64-darwin
Date: Fri, 16 Jan 2026 23:24:03 +0000
Message-ID: <480849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480849
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

try to build telegram-desktop or materialgram which depend on tg_owt which depend on compiler-rt-libc

or build shell-gpt

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

I don't know how to search on hydra

### Relevant log output

```console
RTUbsan.osx.dir/ubsan_type_hash.cpp.o lib/ubsan/CMakeFiles/RTUbsan.osx.dir/ubsan_type_hash_itanium.cpp.o lib/ubsan/CMakeFiles/RTUbsan.osx.dir/ubsan_type_hash_win.cpp.o   && :
2026-01-16T21:35:48.9614740Z        > Warning: supplying the --target x86_64-apple-macos != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-01-16T21:35:48.9617740Z        > ld: warning: changing Mac Catalyst minOS version from 13.1 to 17.0
2026-01-16T21:35:48.9618700Z        > ld: -sdk_version may not be used for zippered binaries
2026-01-16T21:35:48.9619800Z        > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
2026-01-16T21:35:48.9620870Z        > ninja: build stopped: subcommand failed.
2026-01-16T21:35:48.9621480Z        For full logs, run:
2026-01-16T21:35:48.9622350Z          nix log /nix/store/fcbmzh97v6baypqn7bj8vx1b3d0pdrv3-compiler-rt-libc-19.1.7.drv
2026-01-16T21:35:48.9624290Z error: Cannot build '/nix/store/wy31wk4drwabrmhgbyh47g1ws7yccq4x-clang-wrapper-19.1.7.drv'.
2026-01-16T21:35:48.9625390Z        Reason: 1 dependency failed.
2026-01-16T21:35:48.9625920Z        Output paths:
2026-01-16T21:35:48.9626590Z          /nix/store/6n3skncx5ihhxd5cjzympd4v6p68n2vc-clang-wrapper-19.1.7
2026-01-16T21:35:48.9628140Z error: Build failed due to failed dependency
2026-01-16T21:35:48.9629130Z error: Cannot build '/nix/store/mij24dc337782lffck53yj6yxqdwhxvv-stdenv-darwin.drv'.
2026-01-16T21:35:48.9630120Z        Reason: 1 dependency failed.
2026-01-16T21:35:48.9630640Z        Output paths:
2026-01-16T21:35:48.9631230Z          /nix/store/chvwqcg47h38vw55wf82af0m90ml49sb-stdenv-darwin
2026-01-16T21:35:48.9632030Z error: Build failed due to failed dependency
2026-01-16T21:35:48.9633170Z error: Cannot build '/nix/store/izx210mifdq95bc9wyai9a4psp6z8isj-tg_owt-0-unstable-2025-06-02.drv'.
2026-01-16T21:35:48.9634330Z        Reason: 1 dependency failed.
2026-01-16T21:35:48.9634850Z        Output paths:
2026-01-16T21:35:48.9635620Z          /nix/store/6v26piz9akik5g5r6pqaacd8p7h137b2-tg_owt-0-unstable-2025-06-02-dev
2026-01-16T21:35:48.9636900Z          /nix/store/dpd36pmp239brn3hvyann1bcd7przz86-tg_owt-0-unstable-2025-06-02
2026-01-16T21:35:48.9637880Z error: Build failed due to failed dependency
```

### Additional context

_No response_

### System metadata

TODO

### Notify maintainers

@RossComputerGuy @alyssais @Ericson2314 @emilazy @lovek323 @rrbutani @sternenseemann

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480849
