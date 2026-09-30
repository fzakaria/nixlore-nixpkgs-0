From: "Brawl345" <Brawl345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swiftpm: aborts on macOS < 26, swift-collections has no rpath for libswiftCompatibilitySpan.dylib
Date: Wed, 30 Sep 2026 15:45:53 +0000
Message-ID: <568710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568710
X-GitHub-Login: Brawl345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since the Swift 6.2.4 update (#557896), every swiftpm command aborts on macOS 14 before doing anything. Any derivation that uses the swiftpm setup hook fails in buildPhase with exit code 134.

`libDequeModule.dylib`, `libBasicContainers.dylib` and `libContainersPreview.dylib` from `swift-collections` link `@rpath/libswiftCompatibilitySpan.dylib`, the `Span` back-deployment library for deployment targets below macOS 26. They have no `LC_RPATH`. The only rpath in the load chain is `/usr/lib/swift` from the swiftpm executable. macOS 26 has the library there, but macOS 14 doesn't. The library does exist in `swiftPackages.stdlib` under `lib/swift-6.2/macosx/`, but nothing points to it. The stdlib rpath hook (checked by swiftpm's `backdeploy-references-stdlib` test) only covers binaries built with SwiftPM, not the CMake-built swift-collections.

### Steps to reproduce

1. Use macOS 14 (tested on 14.7.7, aarch64).
2. Run `nix shell github:NixOS/nixpkgs/b6c8664de9b6cc07fe5666a29f91884ba81197c4#swiftpm -c swift-build --version`

### Expected behaviour

swift-build prints its version.

### Screenshots

_No response_

### Relevant log output
```console
dyld[46153]: Library not loaded: @rpath/libswiftCompatibilitySpan.dylib
  Referenced from: <B9EAAEA2-A94C-39BB-8E6B-9317BBE485A5> /nix/store/al893w5wnl0abwy18x8qms909zd2m33d-swift-collections-1.6.0/lib/libDequeModule.dylib
  Reason: tried: '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file), '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file), '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file), '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file), '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file), '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file), '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file), '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file), '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file), '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file), '/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswiftCompatibilitySpan.dylib' (no such file)
zsh: abort      nix shell  -c swift-build --version
```
### Additional context

Adding the rpath to swift-collections and building swiftpm against it fixes it locally:
```nix
swift-collections = pkgs.swiftPackages.swift-collections.overrideAttrs (oldAttrs: {
  postFixup = (oldAttrs.postFixup or "") + ''
    for dylib in "''${!outputLib}"/lib/*.dylib; do
      install_name_tool -add_rpath ${lib.getLib stdlib}/lib/swift-${lib.versions.majorMinor swift_release}/macosx "$dylib"
    done
  '';
});
swiftpm = pkgs.swiftpm.override { inherit swift-collections; };
```
**DISCLAIMER:**
I used an LLM (Claude) to debug this and draft the report. I ran the reproducer and the workaround myself. Hope that's not a problem! I just noticed a build failure in one of my (private) packages and told Claude to search for the root bug ;)

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/84xbks2h7qk6lavs0pk4j6898381sn5p-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@reckenrode @Samasaur1 @stephank

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568710
