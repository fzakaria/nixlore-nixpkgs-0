From: "tulku" <tulku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] glitchtip: fix build with system libs
Date: Mon, 09 Nov 2026 21:59:54 +0000
Message-ID: <585728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585728
X-GitHub-Login: tulku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustPlatform.cargoSetupHook` now forces system libraries, so three glitchtip dependencies fail in their build scripts:

> AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.

> Can't probe for zstd in pkg-config

- `python3Packages.django-vcache` and `python3Packages.django-vpg`: add `aws-lc` to `buildInputs` and `pkg-config` (which `aws-lc-sys` uses to find it) to `nativeBuildInputs`.
- `glitchtip-rust`: add `aws-lc`, `zstd` and `pkg-config`. Inside the Python scope `zstd` is the Python module, so `package.nix` passes the C library explicitly.

With #578849, `glitchtip` builds on x86_64-linux. This combines #585726 and #585727.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Claude Code (claude-opus-5-5) helped find the cause and write this change. I reviewed and built it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/585728
base-commit: ef1590771889d8bd3a2ba2e17ae5c0c997f57a4e
