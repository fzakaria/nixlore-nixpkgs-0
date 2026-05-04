From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: grpc
Date: Mon, 04 May 2026 12:26:17 +0000
Message-ID: <516490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516490
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```
pkgs: let
  inherit
    (pkgs)
    pkgsi686Linux
    ;
in {
  grpc = pkgsi686Linux.grpc;
}
```
Building the latest grpc pkg from master in anyway for 32bit seems broken.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

It looks like it failes to link parts / all? absl things to grpc
```console
> /nix/store/2z9bsc9rbyfky3dgyxzbqph5fkw2ab57-binutils-2.46/bin/ld.bfd: libgrpc_plugin_support.so.1.80.0: undefined reference to `absl::lts_20260107::container_internal::PrepareInsertLarge(absl::lts_20260107::container_internal::CommonFields&, absl::lts_20260107::container_internal::PolicyFunctions const&, unsigned int, absl::lts_20260107::container_internal::NonIterableBitMask<unsigned short, 16, 0>, absl::lts_20260107::container_internal::FindInfo)'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/grpc_node_plugin.dir/build.make:187: grpc_node_plugin] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1323: CMakeFiles/grpc_node_plugin.dir/all] Error 2
       > [  8%] Linking CXX executable grpc_objective_c_plugin
       > /nix/store/2z9bsc9rbyfky3dgyxzbqph5fkw2ab57-binutils-2.46/bin/ld.bfd: libgrpc_plugin_support.so.1.80.0: undefined reference to `absl::lts_20260107::container_internal::PrepareInsertLarge(absl::lts_20260107::container_internal::CommonFields&, absl::lts_20260107::container_internal::PolicyFunctions const&, unsigned int, absl::lts_20260107::container_internal::NonIterableBitMask<unsigned short, 16, 0>, absl::lts_20260107::container_internal::FindInfo)'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/grpc_csharp_plugin.dir/build.make:187: grpc_csharp_plugin] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1290: CMakeFiles/grpc_csharp_plugin.dir/all] Error 2
       > /nix/store/2z9bsc9rbyfky3dgyxzbqph5fkw2ab57-binutils-2.46/bin/ld.bfd: libgrpc_plugin_support.so.1.80.0: undefined reference to `absl::lts_20260107::container_internal::PrepareInsertLarge(absl::lts_20260107::container_internal::CommonFields&, absl::lts_20260107::container_internal::PolicyFunctions const&, unsigned int, absl::lts_20260107::container_internal::NonIterableBitMask<unsigned short, 16, 0>, absl::lts_20260107::container_internal::FindInfo)'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/grpc_php_plugin.dir/build.make:187: grpc_php_plugin] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1389: CMakeFiles/grpc_php_plugin.dir/all] Error 2
       > /nix/store/2z9bsc9rbyfky3dgyxzbqph5fkw2ab57-binutils-2.46/bin/ld.bfd: libgrpc_plugin_support.so.1.80.0: undefined reference to `absl::lts_20260107::container_internal::PrepareInsertLarge(absl::lts_20260107::container_internal::CommonFields&, absl::lts_20260107::container_internal::PolicyFunctions const&, unsigned int, absl::lts_20260107::container_internal::NonIterableBitMask<unsigned short, 16, 0>, absl::lts_20260107::container_internal::FindInfo)'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/grpc_objective_c_plugin.dir/build.make:187: grpc_objective_c_plugin] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1356: CMakeFiles/grpc_objective_c_plugin.dir/all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-1017-oem, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ykmccwh1wizbdg331djsyv0imp6z0r1x-nixpkgs/nixpkgs`

### Notify maintainers

@LnL7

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516490
