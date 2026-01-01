From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qt5.qtwebengine
Date: Thu, 01 Jan 2026 16:04:56 +0000
Message-ID: <475938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475938
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build libsForQt5.qt5.qtwebengine
Build of qtwebengine-5.15.19 fails, causing the build of parent package stremio-shell-4.4.168 to fail.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/7qna1vjdrgcb7zs7xjfbb15zfvd59l28-qtwebengine-5.15.19.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/g9rdv9swjv1fbf5vgbrmnp13k7yzp6sg-qtwebengine-5.15.19
         /nix/store/gjvn38qspkmax6hbks3bh61ifaxyl5ns-qtwebengine-5.15.19-dev
         /nix/store/kbcvja8bfnvjw0dzjshvkbcwf69yk4xs-qtwebengine-5.15.19-bin
       Last 25 log lines:
       >       |                                   ^
       > ../../3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/trace_packet.h: At global scope:
       > ../../3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/trace_packet.h:43:20: error: 'uint32_t' does not name a type
       >    43 |   static constexpr uint32_t kPacketFieldNumber = 1;
       >       |                    ^~~~~~~~
       > ../../3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/trace_packet.h:27:1: note: 'uint32_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
       >    26 | #include "perfetto/ext/tracing/core/slice.h"
       >   +++ |+#include <cstdint>
       >    27 |
       > ../../3rdparty/chromium/third_party/perfetto/src/tracing/core/trace_packet.cc: In member function 'std::tuple<char*, long unsigned int> perfetto::TracePacket::GetProtoPreamble()':
       > ../../3rdparty/chromium/third_party/perfetto/src/tracing/core/trace_packet.cc:54:50: error: 'kPacketFieldNumber' was not declared in this scope
       >    54 |   constexpr uint8_t tag = MakeTagLengthDelimited(kPacketFieldNumber);
       >       |                                                  ^~~~~~~~~~~~~~~~~~
       > ../../3rdparty/chromium/third_party/perfetto/src/tracing/core/trace_packet.cc:55:21: error: non-constant condition for static assertion
       >    55 |   static_assert(tag < 0x80, "TracePacket tag should fit in one byte");
       >       |                 ~~~~^~~~~~
       > [1533/24855] CXX obj/third_party/perfetto/src/trace_processor/db/lib/column.orack_tracker.o[Ko
       > ninja: build stopped: subcommand failed.
       > make[3]: *** [Makefile.gn_run:372: run_ninja] Error 1
       > make[3]: Leaving directory '/build/source/src/core'
       > make[2]: *** [Makefile:82: sub-gn_run-pro-make_first] Error 2
       > make[2]: Leaving directory '/build/source/src/core'
       > make[1]: *** [Makefile:80: sub-core-make_first] Error 2
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:49: sub-src-make_first] Error 2
       For full logs, run:
         nix log /nix/store/7qna1vjdrgcb7zs7xjfbb15zfvd59l28-qtwebengine-5.15.19.drv
error: Cannot build '/nix/store/xw8vxq914wc9yhd2kfdi88wbj8ismb01-stremio-shell-4.4.168.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0myfpw507k9v3hxn6mnilynnkxjw9zni-stremio-shell-4.4.168
error: Build failed due to failed dependency
error: Cannot build '/nix/store/16yqymlsrj47fckpr4ws07qva8gq5xvx-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/48n7qkclas0dn7394mqdcx0vhhnikbxq-system-path
```
### Additional context

[qtwebengine-5.15.19-20260101.log](https://github.com/user-attachments/files/24401791/qtwebengine-5.15.19-20260101.log)

### System metadata

`nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0-cachyos, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - nixpkgs: `/nix/store/ri19g370fjy8qwsfvg0fh7p6ziqmda4l-source``

### Notify maintainers

@matthewbauer
@griffi-gh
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
GitHub: https://github.com/NixOS/nixpkgs/issues/475938
