From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] crossmacro: 1.3.1 -> 1.5.0
Date: Mon, 21 Sep 2026 00:11:12 +0000
Message-ID: <565380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565380
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CrossMacro is updated from 1.3.1 to 1.5.0.

This updates both `crossmacro` and `crossmacro-daemon` together because the 1.5.0 release changes the IPC protocol from
version 3 to version 4. The UI and daemon therefore need to be updated atomically and should not be mixed with the
previous release.

The UI package now selects the upstream Linux or macOS UI project according to the target platform, while the privileged
daemon remains Linux-only. Linux-specific native dependencies are restricted to Linux builds, and the UI and daemon use
separate NuGet dependency locks.

The package definitions use the current Native AOT and `buildDotnetModule` setup. The UI package also includes tests for
its version output, desktop entry, symlinks, and AppStream metadata.

Upstream changelog:

https://github.com/alper-han/CrossMacro/releases/tag/v1.5.0

The packages were built and smoke-tested on x86_64-linux. The aarch64-linux and aarch64-darwin package definitions were
evaluated with dry-runs, but native builds were not performed on those platforms.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/565380
base-commit: 9a34208e1dfe2a08319cb37243999d245c6b8bbe
