From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter335.buildFlutterApplication: cannot build package when package_graph.json is missing
Date: Tue, 19 Aug 2025 00:02:42 +0000
Message-ID: <434870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434870
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

pkgs/development/compilers/flutter/versions/3_35/patches/avoid-crash-on-missing-package-graph-json.patch is a faulty patch, which causes native assets to not be built properly during package building, resulting in a package that cannot run correctly.

### Steps to reproduce

use flutter335.buildFlutterApplication build a package

### Expected behaviour

Able to build the application correctly even without package_graph.json.

### Screenshots

_No response_

### Relevant log output
```console
Storage init failed: MissingPluginException(No implementation found for method getApplicationSupportDirectory on channel plugins.flutter.io/path_provider)
Stack trace: *** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 117249, tid: 140100631504576, name io.flutter.ui
os: linux arch: x64 comp: no sim: no
build_id: '7b5401655c0796388b2e70fb414a302e'
isolate_dso_base: 7f6b63673000, vm_dso_base: 7f6b63673000
isolate_instructions: 7f6b63999c80, vm_instructions: 7f6b63993000
    #00 abs 00007f6b63fddb6c virt 000000000096ab6c _kDartIsolateSnapshotInstructions+0x643eec
<asynchronous suspension>
    #01 abs 00007f6b63f6d8aa virt 00000000008fa8aa _kDartIsolateSnapshotInstructions+0x5d3c2a
<asynchronous suspension>
    #02 abs 00007f6b63ff27aa virt 000000000097f7aa _kDartIsolateSnapshotInstructions+0x658b2a
<asynchronous suspension>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.05 (Uakari)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - channels(root): `"nixos-24.05"`
 - channels(user): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@ericdallo @mkg20001 @RossComputerGuy @FlafyDev @hacker1024

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434870
