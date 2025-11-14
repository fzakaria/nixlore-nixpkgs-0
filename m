From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: imhex
Date: Fri, 14 Nov 2025 03:51:43 +0000
Message-ID: <461452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461452
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
nix shell "github:NixOS/nixpkgs/nixos-unstable#imhex"
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313172056/

### Relevant log output
```console
/build/ImHex-source-1.37.4/lib/external/pattern_language/lib/source/pl/lib/std/time.cpp: In lambda function:
/build/ImHex-source-1.37.4/lib/external/pattern_language/lib/source/pl/lib/std/time.cpp:60:43: error: 'localtime' is not a member of 'fmt'
   60 |                     auto localTime = fmt::localtime(time);
      |                                           ^~~~~~~~~
/build/ImHex-source-1.37.4/lib/external/pattern_language/lib/source/pl/lib/std/time.cpp:60:43: note: suggested alternatives:
In file included from /nix/store/dqgfdpr53ldqmdfmginb1z6kzslkzsdl-glibc-2.40-66-dev/include/pthread.h:23,
                 from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu/bits/gthr-default.h:35,
                 from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu/bits/gthr.h:157,
                 from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/bits/atomic_wait.h:40,
                 from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/bits/atomic_base.h:42,
                 from /nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0/include/c++/14.3.0/atomic:50,
                 from /build/ImHex-source-1.37.4/lib/external/pattern_language/lib/include/pl/pattern_language.hpp:3,
                 from /build/ImHex-source-1.37.4/lib/external/pattern_language/lib/include/pl.hpp:3,
                 from /build/ImHex-source-1.37.4/lib/external/pattern_language/lib/source/pl/lib/std/time.cpp:1:
/nix/store/dqgfdpr53ldqmdfmginb1z6kzslkzsdl-glibc-2.40-66-dev/include/time.h:136:19: note:   'localtime'
  136 | extern struct tm *localtime (const time_t *__timer) __THROW;
      |                   ^~~~~~~~~
/nix/store/dqgfdpr53ldqmdfmginb1z6kzslkzsdl-glibc-2.40-66-dev/include/time.h:136:19: note:   'localtime'
/build/ImHex-source-1.37.4/lib/external/pattern_language/lib/source/pl/lib/std/time.cpp:62:53: error: could not convert '{<expression error>}' from '<brace-enclosed initializer list>' to 'std::optional<pl::core::Token::Literal>'
   62 |                     return { packTMValue(localTime) };
      |                                                     ^
      |                                                     |
      |                                                     <brace-enclosed initializer list>
make[2]: *** [lib/external/pattern_language/lib/CMakeFiles/libpl.dir/build.make:779: lib/external/pattern_language/lib/CMakeFiles/libpl.dir/source/pl/lib/std/time.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:3113: lib/external/pattern_language/lib/CMakeFiles/libpl.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251108.b6a8526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.12.2) 2.32.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ipyw6f3ah05zxy1imaydg5bmr8qmsiyc-source`

### Notify maintainers

@kashw2 @cafkafk @GovanifY @ryand56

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461452
