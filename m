From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dotnet-stage0-sdk-8.0.120
Date: Thu, 09 Oct 2025 01:36:06 +0000
Message-ID: <450138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450138
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-shell -p famistudio

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[ 25%] Building CXX object md/runtime/CMakeFiles/mdruntime-dbi.dir/metamodel.cpp.o
      [ 25%] Building CXX object utilcode/CMakeFiles/utilcodestaticnohost.dir/sbuffer.cpp.o
      [ 25%] Building CXX object md/compiler/CMakeFiles/mdcompiler-dbi.dir/assemblymd_emit.cpp.o
      In file included from <built-in>:1:
      In file included from /nix/var/nix/builds/nix-82714-969901902/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/obj/coreclr/osx.arm64.Release/debug/di/CMakeFiles/cordbdi.dir/cmake_pch.hxx:5:
      In file included from /nix/var/nix/builds/nix-82714-969901902/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/coreclr/debug/di/stdafx.h:30:
      /nix/var/nix/builds/nix-82714-969901902/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/coreclr/debug/di/rspriv.h:6357:36: error: in-class initializer for static data member is not a constant expression
       6357 |     static const CorDebugUserState kInvalidUserState = CorDebugUserState(-1);
            |                                    ^                   ~~~~~~~~~~~~~~~~~~~~~
      /nix/var/nix/builds/nix-82714-969901902/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/coreclr/debug/di/rspriv.h:6357:56: note: integer value -1 is outside the valid range of values [0, 511] for the enumeration type 'CorDebugUserState'
       6357 |     static const CorDebugUserState kInvalidUserState = CorDebugUserState(-1);
            |                                                        ^
      [ 25%] Building CXX object md/datasource/CMakeFiles/mddatasource_dbi.dir/api.cpp.o
      1 error generated.


........


       >
       >   'runtime' failed during build.
       >   See '/nix/var/nix/builds/nix-82714-969901902/dotnet-8.0.120/artifacts/logs/runtime.log' for more information.
       >   'dotnet' failed during build.
       For full logs, run:
         nix log /nix/store/n6azv6a3ih408illpw6b04vw792ha6k7-dotnet-stage0-vmr-8.0.20.drv
error: Cannot build '/nix/store/wbz26csnznajy7ya9c2fvfa1f8y27ry0-dotnet-stage0-sdk-8.0.120.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fjqvxyqpszpn09lk3b85y83l3fgqq27y-dotnet-stage0-sdk-8.0.120-artifacts
         /nix/store/j9kbw6wlrk1q31vnfy3ir1sfac4nkwl2-dotnet-stage0-sdk-8.0.120-man
         /nix/store/nldi0karl4n8y14wiamdg10crzrmpvg2-dotnet-stage0-sdk-8.0.120
error: Cannot build '/nix/store/8m19pbcgnzz0k8n43mzsrma3hmbf2ivc-dotnet-vmr-8.0.20.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/913ll2a1dj3l0cmmmnc996p9a5jibjjg-dotnet-vmr-8.0.20-man
         /nix/store/rh4wzb5d8m91w1mwv9bd7ajl39n2qqcn-dotnet-vmr-8.0.20
error: Cannot build '/nix/store/8m19pbcgnzz0k8n43mzsrma3hmbf2ivc-dotnet-vmr-8.0.20.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/913ll2a1dj3l0cmmmnc996p9a5jibjjg-dotnet-vmr-8.0.20-man
         /nix/store/rh4wzb5d8m91w1mwv9bd7ajl39n2qqcn-dotnet-vmr-8.0.20
error: Cannot build '/nix/store/44513pcllwhxaz7mfzaaqp3wgmqmmi9g-Microsoft.AspNetCore.App.Ref-8.0.20.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mzqm847wdsapfy6hdfb6df3cgq4ad34h-Microsoft.AspNetCore.App.Ref-8.0.20
error: Cannot build '/nix/store/9njminha65i8xl655960gfqi7vbjk8k7-dotnet-aspnetcore-runtime-8.0.20.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kn1aqq81fdpz2qpgrnkpd2h2glcsanns-dotnet-aspnetcore-runtime-8.0.20
         /nix/store/mb62a8zwkmm3ravy9mc7pw3glpms57bp-dotnet-aspnetcore-runtime-8.0.20-man
error: Cannot build '/nix/store/bdscip7xqihb040wvkcn4r3qvxm8gjzv-dotnet-runtime-8.0.20.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6qh8l3jb962llazyfalyadi4im15rxk4-dotnet-runtime-8.0.20
         /nix/store/avn37lj0s9fsp4f3iwr4pikgkgf50s8w-dotnet-runtime-8.0.20-man
error: Cannot build '/nix/store/ag7cvm4v885039h6hcv3lg3mcs6yaqwj-famistudio-4.4.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3lgi84ag7ndzb3pwfsh17zicfyjra8wn-famistudio-4.4.2
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/4bbp4y6fqd5jm3904hklvn9myjqbim2b-source`

### Notify maintainers

@kuznero @mdarocha @corngood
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
GitHub: https://github.com/NixOS/nixpkgs/issues/450138
