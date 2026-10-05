From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swift: linking packages with c++ interop fails with both gnu ld and lld
Date: Mon, 05 Oct 2026 12:21:17 +0000
Message-ID: <570491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570491
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Building a swift package with C++ interop enabled fails with a linking error:
```
ld.bfd: /nix/store/…-stdlib-6.2.4-dev/lib/libswiftCxx.a(Cxx.o): unrecognized relocation type 0x13b in section `swift5_typeref'
ld.bfd: final link failed: bad value
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
Changing the linker to lld (`swiftpmFlags = [ "-Xswiftc" "-use-ld=lld" ]`) ends up with a different set of errors:
```
ld.lld: error: corrupt input file: version definition index 0 for symbol $ss12_SmallStringVyABSgSRys5UInt8VGcfC is out of bounds
ld.lld: error: corrupt input file: version definition index 0 for symbol $ss6SIMD64V8highHalfs6SIMD32VyxGvs is out of bounds
ld.lld: error: corrupt input file: version definition index 0 for symbol $ss30KeyedDecodingContainerProtocolP15decodeIfPresent_6forKeys6UInt64VSgAFm_0I0QztKFTq is out of bounds
ld.lld: error: corrupt input file: version definition index 0 for symbol $sSeTL is out of bounds
ld.lld: error: corrupt input file: version definition index 0 for symbol $ss5UInt8V5WordsVMa is out of bounds
```
### Steps to reproduce

Try to build the following Swift package with `main.swift`:
```swift
import CxxStdlib

let hello = std.string("Hello, C++!")
print(Array(hello).count)
```
```swift
// swift-tools-version: 6.2

import PackageDescription

let package = Package(
  name: "Repro",
  targets: [
    .executableTarget(
      name: "Repro",
      swiftSettings: [.interoperabilityMode(.Cxx)]
    )
  ]
)

```
```nix
{
  pkgs ? import <nixpkgs> { },
}:
pkgs.swiftPackages.stdenv.mkDerivation {
  name = "swift-cxx-interop-link-repro";

  src = ./.;

  strictDeps = true;

  nativeBuildInputs = [
    pkgs.swiftPackages.swift
    pkgs.swiftPackages.swiftpm
  ];

  installPhase = ''
    runHook preInstall
    "$(swiftpmBinPath)/Repro" | tee "$out"
    runHook postInstall
  '';
}
```
### Expected behaviour

Linking should finish successfully independent of what linker is being used

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.8.0-117-generic`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/y4g1nqn7vc8gxh49ni12cpksg9xc154y-source`

### Notify maintainers

cc @reckenrode @Samasaur1 @stephank

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570491
