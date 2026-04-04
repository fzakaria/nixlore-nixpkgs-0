From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin.ICU: avoid conflicts with the system libicucore
Date: Sat, 04 Apr 2026 02:13:54 +0000
Message-ID: <506470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506470
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ICU C++ ABI is not stable and can change from version to version. If the system `libicucore.A.dylib` is pulled into a process at the same time as `libicucore.A.dylib` from Nixpkgs, it can result in a crash when those two dylibs are from different ICU versions.

For example, macOS 26.4 appears to have updated ICU to ICU 78, but the source release packages is still ICU 76. This causes `dotnet --info` to crash when it tries to load `libicucore.dylib`, gets both, and the symbols get mixed up.

This patch avoids the issue by adding a version suffix to the C++ symbols. When `dotnet` loads `libicucore.dylib`, the symbols are resolved correctly, and it no longer crashes. Note that the C symbols are note versioned because they are exported as the stable ABI.

Fixes https://github.com/NixOS/nixpkgs/issues/502224.

Note: I tested with `nix build -f . dotnet-sdk_10` and confirmed that `dotnet --info` works.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506470
base-commit: e6e95ea2b71abd4dfc3c6632e7b930f37840fc8e
