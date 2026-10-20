From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pfw: init at 0.0.9
Date: Tue, 20 Oct 2026 09:57:43 +0000
Message-ID: <576320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576320
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: [pfw](https://github.com/pointfreeco/pfw), Point-Free's MIT-licensed CLI for installing and managing Point-Free Way agent skills.

It is built from source with SwiftPM, building only the `pfw` product, the same way upstream's Homebrew formula does. Upstream requires macOS 15, so the package uses `apple-sdk_15` with `darwinMinVersionHook "15.0"`, following `container`. Only the binary is installed. The SwiftPM resource bundles that ZIPFoundation and NIOPosix generate contain only privacy manifests, and the Homebrew formula doesn't install them either.

Tested on aarch64-darwin: `pfw --version` prints `0.0.9`, and `pfw --help`, `pfw status` and `pfw list` work against an existing install.

Note: the binary embeds `#filePath` strings that include the build directory, so on hosts whose build directory differs between runs (unsandboxed builds, for example) `nix-build --check` reports a difference. This comes from dependencies such as swift-clocks and combine-schedulers and applies to Swift packages generally, not just this one.

## Automation disclosure

The package and this description were drafted with oh-my-pi (Claude Opus 5.5) and reviewed before submission. The commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576320
base-commit: 29d820b35333f7a93aa631d0dc01a307798df44c
