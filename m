From: "connormharris" <connormharris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6.qtwebengine 6.11.0: missing C++ stdlib headers on aarch64-darwin (apple-sdk-15.5 + clang-21.1.8)
Date: Mon, 27 Apr 2026 20:25:42 +0000
Message-ID: <514179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514179
X-GitHub-Login: connormharris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

qt6.qtwebengine 6.11.0: missing C++ stdlib headers on aarch64-darwin (apple-sdk-15.5 + clang-21.1.8)

### Steps to reproduce

On `aarch64-darwin` (macOS 15.x), run:

     `nix build nixpkgs#qt6.qtwebengine`

     using nixpkgs rev 0726a0ecb6d4e08f6adced58726b95db924cef57 (2026-04-22).

### Expected behaviour

Build should have succeeded as it does on Linux.

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/y6zf5l26hmvzfmfs04dncnb11l26vw57-qtwebengine-6.11.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7i1gn6vmbl9inwzdj99r9r4fmf8vhy2m-qtwebengine-6.11.0-dev
         /nix/store/w6dm04ssr9gjizi69rvcmlvg5df4k1sc-qtwebengine-6.11.0
       Last 25 log lines:
       > use_partition_alloc=true
       > use_partition_alloc_as_malloc=false
       > use_qt_freetype=false
       > use_qt_harfbuzz=false
       > use_qt_libjpeg=false
       > use_sysroot=false
       > use_system_libpng=false
       > use_system_xcode=true
       > use_system_zlib=false
       > use_v8_context_snapshot=false
       > use_viz_debugger=false
       > v8_enable_webassembly=false
       > v8_symbol_level=0
       > v8_use_external_startup_data=false
       > webnn_use_tflite=false
       > -- GN *********************************************************************
       > WARNING: Support for linking against a C++ standard library other
       >   than the one in-tree (buildtools/third_party/libc++) is deprecated
       >   and support for this will end. We plan to remove this option in
       >   M138.
       > *********************************************************************
       > Done. Made 27365 targets from 3774 files in 20142ms
       > FAILED: [code=1] src/core/Release/arm64/QtWebEngineCore.stamp src/core/Release/arm64/obj/tools/v8_context_snapshot/v8_context_snapshot.stamp src/core/Release/arm64/QtWebEngineCore /nix/store/w6dm04ssr9gjizi69rvcmlvg5df4k1sc-qtwebengine-6.11.0/.build/qtwebengine-everywhere-src-6.11.0/build/src/core/Release/arm64/QtWebEngineCore.stamp /nix/store/w6dm04ssr9gjizi69rvcmlvg5df4k1sc-qtwebengine-6.11.0/.build/qtwebengine-everywhere-src-6.11.0/build/src/core/Release/arm64/obj/tools/v8_context_snapshot/v8_context_snapshot.stamp /nix/store/w6dm04ssr9gjizi69rvcmlvg5df4k1sc-qtwebengine-6.11.0/.build/qtwebengine-everywhere-src-6.11.0/build/src/core/Release/arm64/QtWebEngineCore
       > cd /nix/store/w6dm04ssr9gjizi69rvcmlvg5df4k1sc-qtwebengine-6.11.0/.build/qtwebengine-everywhere-src-6.11.0/build/src/core && /nix/store/gsslmqvsx6ad8ba1b44a1qy2as37fwcn-cmake-4.1.2/bin/cmake -E env NODEJS_EXECUTABLE=/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node /nix/store/32h48hgy7maisr8p4cpr0fn9ikrzi31x-ninja-1.13.2/bin/ninja -j10 -C /nix/store/w6dm04ssr9gjizi69rvcmlvg5df4k1sc-qtwebengine-6.11.0/.build/qtwebengine-everywhere-src-6.11.0/build/src/core/Release/arm64 QtWebEngineCore
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/y6zf5l26hmvzfmfs04dncnb11l26vw57-qtwebengine-6.11.0.drv
```

### Additional context

The context is a build of the `anki` package, which requires `qtwebengine` for the front end.

### System metadata

unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/f6maq2cyq1jvda0fqn9gxh3lrdcz6w65-nix-info
copying path '/nix/store/f6maq2cyq1jvda0fqn9gxh3lrdcz6w65-nix-info' from 'https://cache.nixos.org'... 
- system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.12.1) 2.32.1`
 - nixpkgs: `/nix/store/i2gsp87gqp16whm9mw0ybk9n84zir01x-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@NickCao 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514179
