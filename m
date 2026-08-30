From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Sun, 30 Aug 2026 03:42:21 +0000
Message-ID: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been a long time coming. I seem to have a knack for volunteering to do big rewrites (the Darwin stdenv, the SDK, and now Swift). 😅

I apologize this took so long. As I [discussed](https://bsky.app/profile/winter.bsky.social/post/3mnd7luaotk2h) on Bluesky, it was a cycle of burnout and long cycles. However, it’s ready, and the foundation is set to make Swift easier to use in Nixpkgs and easier to update and maintain.

I want to thank everyone who joined https://matrix.to/#/%23nixpkgs-swift:matrix.org as well as here and on Discourse who tested, reviewed, and/or provided feedback (@jen20, @booxter, and others). I also want to thank and @lucasly-ba in particular for demonstrating that it is possible to build Swift from an usptream toolchain using a sysroot even if that turned out not to have the right set of trade-offs for building Swift in Nixpkgs.

## And now for the changes themselves …

This PR is a rewrite of the Swift packaging and an update of Swift to Swift 6.2.4. It replaces the single `compiler` derivation that builds LLVM and Swift together with several that build everything separately. The Swift LLVM fork leverages the LLVM packaging already done in Nixpkgs. The Swift bootstrap is now implemented in Nix. The stdlib has been split out into its own package. It should interact with Nixpkgs tooling much better than before.

For the most part, it is compatible with the old Swift packaging except as noted in the packaging changes listed below.

https://www.swift.org/blog/announcing-swift-6/
https://www.swift.org/blog/swift-6.1-released/
https://www.swift.org/blog/swift-6.2-released/

**Note:** This PR has a large number of changes because I wanted to land each part of the rewrite as it is needed, but I also did not want to break eval or existing builds. Until 0c7f9f2589960bd52ffcf4a1186c4fb907e50167, the default Swift is 5.10.1. I confirmed every commit evals using the following `jj run` invocation. It took a while, but it confirmed no evaluation errors. I confirmed that new packages built by doing `jj new <change-id>` and then manually `nix build`ing them.

    $ jj run --jobs 4 --clean --root --ignore-changes -r staging@upstream..swift-6.2-update -- nix-build ci -A eval.baseline --no-out-link --arg evalSystems '["aarch64-darwin" "aarch64-linux" "x86_64-linux"]' --system x86_64-linux

## Changes to packaging

- `swiftPackages.swift` is now a Swift toolchain. It is no longer wrapped. This is a **breaking change**, but it’s likely not one that most packages will notice.
- `swiftPackages.swift` now has (more) tests. Yay, tests!
- Packages for `Dispatch`, `Foundation`, and `XCTest` have been moved to their upstream names. The old names are available as aliases. Cleanup was done to prevent warnings (and eval failures in CI) in Nixpkgs.
- The Swift stdlib is now available as `swiftPackages.stdlib`. The stubs and modules have been removed from the Darwin SDKs. To build Swift applications, you must use the stdlib package, which is part of the toolchain.
- It is no longer necessary to use a custom `stdenv` when building Swift packages. This was a common footgun. The default `stdenv` will just work because Swift finds and uses `clang` in the toolchain.
- Swift is bootstrapped in Nix. This is because (as noted in the commit messages) the bootstrap build doesn’t work on Darwin, but it also prepares for using the Swift 6.2 compiler to bootstrap subsequent versions of Swift.
- A `fetchSwiftPMDeps` FOD has been added to make packaging Swift dependencies a lot easier. In most cases, you don’t have to do anything. Just add it to your package, and the dependencies will be made available.

Other than `age-plugin-se`, which used a custom vendoring method, I did not convert any packages outside of the Swift package set to use `fetchSwiftPMDeps`. `swiftpm2nix` is still supported and works. It was updated to use the same vendoring method as `fetchSwiftPMDeps`. Maintainers who would prefer to use `fetchSwiftPMDeps` can update their packages accordingly once this is merged.

## Limitations

- Cross-compilation is not implemented. It’s also not currently implemented, so this is not a regression.
- Some Darwin frameworks require macro dylibs shipped with Xcode. These are not available. Notable users are AppleIntelligence, Swift Data, and SwiftUI in the 27.0 SDK (not available yet in Nixpkgs, but it will be soon).
- I have included a patch to build libdispatch on Musl, but Swift assumes that Musl is static, which is not true in Nixpkgs. Work will be required to support Musl as a non-static platform.

## Future directions

- Once this is open, I plan to start working on the Swift 6.3.2 update (or Swift 6.4 if the release is out by then). It will leverage the Swift 6.2 compiler to bootstrap the new release.
- Packages that are independent of the compiler have update scripts. The toolchain does not have an updater. I will be adding it as part of the Swift 6.3.2 update.
- Cross-compilation needs to be implemented, which I want to use to support the WASM and Android SDKs.
- Determine whether https://github.com/NixOS/nixpkgs/issues/243681, https://github.com/NixOS/nixpkgs/issues/242779, and https://github.com/NixOS/nixpkgs/issues/331943 are still issues.

## Fixes/closes

- Fixes https://github.com/NixOS/nixpkgs/issues/311565
- Closes https://github.com/NixOS/nixpkgs/issues/343210
- Fixes https://github.com/NixOS/nixpkgs/issues/346866
- Fixes https://github.com/NixOS/nixpkgs/issues/379859

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557896
base-commit: 14d9dae8f60e1105f76c383fff0af2fd5e18a91e
