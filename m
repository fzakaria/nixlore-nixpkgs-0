From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang/cmake: scanning for modules fail
Date: Wed, 15 Oct 2025 13:46:36 +0000
Message-ID: <452260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452260
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to build software with newer CMake (4.1) and newer Clang (21+) the automatic C++ modules infrastructure is set-up.

Sadly this seems to fail on nix: when trying to build my software, the automated clang-scan-deps invocation fails (it works if I disable modules altogether in CMake): 

    fatal error: 'sys/types.h' file not found

This file obviously exists but it seems clang-scan-deps hasn't been patched to look at the right place.

```
[1/2605] Scanning /build/score/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc for CXX dependencies
FAILED: [code=1] src/plugins/score-plugin-audio/CMakeFiles/zita-alsa-pcmi.dir/__/__/__/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc.o.ddi 
"/nix/store/49aj2pqs10jkr5lf3ds87iynqp1v98k8-clang-21.1.1/bin/clang-scan-deps" -format=p1689 -- /nix/store/d6syhmcp4rldmcc9bk42zssndi4q7kwq-clang-wrapper-21.1.1/bin/clang++ -DQT_DISABLE_DEPRECATED_BEFORE=0x0609ff -DQT_NO_KEYWORDS -I/build/score/build/src/plugins/score-plugin-audio -I/build/score/src/plugins/score-plugin-audio -I/build/score/build -I/build/score/3rdparty/libossia/src -I/build/score/3rdparty/libossia/3rdparty/zita-alsa-pcmi -isystem /build/score/3rdparty/libossia/3rdparty/nano-signal-slot -isystem /build/score/3rdparty/libossia/3rdparty/readerwriterqueue -isystem /build/score/3rdparty/magicitems/include -isystem /build/score/3rdparty/avendish/include -w -O3 -DNDEBUG -std=gnu++23 -fPIC -Wno-gnu-anonymous-struct -Wno-nested-anon-types -Wno-dtor-name -Wno-null-conversion -Wno-error=missing-exception-spec -Wno-sign-compare -fopenmp-simd -mcx16 -x c++ /build/score/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc -c -o src/plugins/score-plugin-audio/CMakeFiles/zita-alsa-pcmi.dir/__/__/__/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc.o -resource-dir "/nix/store/d6syhmcp4rldmcc9bk42zssndi4q7kwq-clang-wrapper-21.1.1/resource-root" -MT src/plugins/score-plugin-audio/CMakeFiles/zita-alsa-pcmi.dir/__/__/__/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc.o.ddi -MD -MF src/plugins/score-plugin-audio/CMakeFiles/zita-alsa-pcmi.dir/__/__/__/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc.o.ddi.d > src/plugins/score-plugin-audio/CMakeFiles/zita-alsa-pcmi.dir/__/__/__/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc.o.ddi.tmp && mv src/plugins/score-plugin-audio/CMakeFiles/zita-alsa-pcmi.dir/__/__/__/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc.o.ddi.tmp src/plugins/score-plugin-audio/CMakeFiles/zita-alsa-pcmi.dir/__/__/__/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc.o.ddi
Error while scanning dependencies for /build/score/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc:
/build/score/3rdparty/libossia/3rdparty/zita-alsa-pcmi/zita-alsa-pcmi-ardour.cc:23:10: fatal error: 'sys/types.h' file not found
```

### Steps to reproduce

Build a C++ app with cmake and clang

### Expected behaviour

Build works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Github actions nix docker image

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452260
