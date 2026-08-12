From: "amielke" <amielke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chatgpt: add Linux support
Date: Wed, 12 Aug 2026 12:00:44 +0000
Message-ID: <551852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551852
X-GitHub-Login: amielke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Linux support to the existing `chatgpt` package using OpenAI's official
Linux `.deb` distributions.

The existing macOS package remains supported and keeps its current update
mechanism.

Linux packaging includes:

- x86_64-linux and aarch64-linux sources
- Electron runtime dependencies and auto-patchelf integration
- native Wayland selection in Wayland sessions while retaining X11 support
- support for user-defined Ozone flags
- writable per-version cache for bundled ChatGPT/Codex plugins, since resources
  copied directly from the immutable Nix store otherwise retain read-only modes
- desktop entry and official application icon integration
- `xdg-utils` in the runtime PATH
- separate Linux update script for the official amd64 and arm64 builds

I also add myself as a maintainer while retaining @wattmto as the existing
maintainer.

### Testing

On x86_64-linux:

- `nix build .#chatgpt`
- `nix-build -A chatgpt --arg config '{ allowUnfree = true; }'`
- application starts successfully
- `chatgpt --version` executes successfully
- desktop entry and application icon work
- bundled plugin cache is writable and functional
- application exits cleanly via File -> Quit
- native Wayland launch tested

For aarch64-linux:

- official OpenAI arm64 `.deb` inspected
- package architecture verified as AArch64
- package derivation evaluates successfully
- not built or executed on AArch64 hardware

The Linux updater was run successfully against the current official amd64 and
arm64 downloads and reproduced the current version and hashes.

LLM assistance is disclosed in the commit trailers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/551852
base-commit: 1b1705e77bc2c48ee29a29c2f04504aff0a14072
