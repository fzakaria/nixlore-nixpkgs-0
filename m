From: "kakapt" <kakapt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.audiotube
Date: Sat, 16 May 2026 01:45:32 +0000
Message-ID: <520685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520685
X-GitHub-Login: kakapt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run `nix build nixpkgs#kdePackages.audiotube`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/fvhy62b225fh19d2kz9mmy931m0b00bg-audiotube-26.04.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1iczgc16yxz6gvs0m55g4m6hca2simmd-audiotube-26.04.1-devtools
         /nix/store/8mqx72icm8vf3m0k046nfw24iaj5sarh-audiotube-26.04.1-debug
         /nix/store/awpkh3kdp76jljg65dfxsx0ia1drwr5m-audiotube-26.04.1
         /nix/store/yzii34j1jz79av8bmf5pkjc0cy50lpg7-audiotube-26.04.1-dev
       Last 25 log lines:
       > cmake: enabled parallel installing
       > Running phase: buildPhase
       > build flags: -j12
       > [1/139] Copying audiotube qml resources into build dir
       > [2/139] Copying audiotube qml sources into build dir
       > [3/139] Generating ts...
       > [4/139] Populating .qmlls.ini file at /build/audiotube-26.04.1/build/.qt/.qmlls.build.ini
       > [5/139] Generating mo...
       > [6/139] Automatic MOC for target ytm
       > [7/139] Building CXX object src/CMakeFiles/ytm.dir/ytm_autogen/mocs_compilation.cpp.o
       > [8/139] Building CXX object src/CMakeFiles/ytm.dir/ytmusic.cpp.o
       > FAILED: [code=1] src/CMakeFiles/ytm.dir/ytmusic.cpp.o
       > /nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ -DQT_NO_CAST_FROM_ASCII -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_CAST_TO_ASCII -DQT
_NO_FOREACH -DQT_NO_KEYWORDS -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_NO_URL_CAST_FROM_STRING -DQT_STRICT_ITERATORS -DQT_USE_QSTRINGBUILDER -DRANDALL_WAS
_HERE -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -I/build/audiotube-26.04.1/build/src -I/build/audiotube-26.04.1/src -I/build/audiotube-26.04.1/build/src/ytm_autogen
/include -isystem /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include -fno-operator-names -Wall -Wextra -Wcast-align -Wchar-subscrip
ts -Wformat-security -Wno-long-long -Wpointer-arith -Wundef -Wnon-virtual-dtor -Woverloaded-virtual -Werror=return-type -Werror=init-self -Werror=undef -Wvla 
-Wdate-time -Wsuggest-override -Wlogical-op -pedantic -Wzero-as-null-pointer-constant -Wmissing-include-dirs -fdiagnostics-color=always -fexceptions -O3 -DNDE
BUG -std=gnu++20 -fvisibility=hidden -fvisibility-inlines-hidden -MD -MT src/CMakeFiles/ytm.dir/ytmusic.cpp.o -MF src/CMakeFiles/ytm.dir/ytmusic.cpp.o.d -o sr
c/CMakeFiles/ytm.dir/ytmusic.cpp.o -c /build/audiotube-26.04.1/src/ytmusic.cpp
       > In file included from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/detail/common.h:12,
       >                  from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/attr.h:13,
       >                  from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/detail/class.h:12,
       >                  from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:12,
       >                  from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/embed.h:12,
       >                  from /build/audiotube-26.04.1/src/ytmusic.cpp:10:
       > /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/conduit/wrap_include_python_h.h:44:10: fatal error: Python.h: 
No such file or directory
       >    44 | #include <Python.h>
       >       |          ^~~~~~~~~~
       > compilation terminated.
       > [9/139] Automatic MOC for target qtdbusextended
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/fvhy62b225fh19d2kz9mmy931m0b00bg-audiotube-26.04.1.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.5, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/520685
