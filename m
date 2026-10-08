From: "cRolandoJr" <cRolandoJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chatgpt: add Linux support
Date: Thu, 08 Oct 2026 19:00:31 +0000
Message-ID: <571829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571829
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add x86_64-linux support to the existing ChatGPT desktop package using the official Debian distribution.

- Split the package into platform-specific `darwin.nix` and `linux.nix` derivations, with `package.nix` selecting the appropriate platform.
- Preserve the existing macOS package and its update script.
- Package the official Linux `.deb`, patch native dependencies and bundled `detect-libc` modules for NixOS compatibility, and provide the runtime libraries needed by the application.
- Add a Linux-specific update script that reads the Debian package metadata and updates the package version and SHA-256 hash.
- Add `crolandojr` as a maintainer for the Linux package.

### Upstream source limitation

The official Linux download currently uses a mutable `/latest/` URL rather than a version-specific URL. The package uses a fixed SHA-256 hash to verify the downloaded artifact, but older builds may become unavailable if upstream replaces the file and the original artifact is not cached.

The Linux update script downloads the current official `.deb` and extracts its version and hash.

### AI assistance disclosure

This contribution was developed with assistance from ChatGPT (OpenAI GPT-6), including packaging guidance, debugging, code review, and drafting this pull request description.

I reviewed the changes, built and launched the Linux application locally, and take responsibility for the submitted code. The existing Darwin packaging was reviewed at the source level but was not built or tested on macOS.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [[NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)] in [[nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)].
  - [ ] [[Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)] at `passthru.tests`.
  - [ ] Tests in [[lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests)] or [[pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [[nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)], [[pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)], [[maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)] and other READMEs.
- [x] Follows the [[automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)].

### Additional verification

- `NIXPKGS_ALLOW_UNFREE=1 nix-build -A chatgpt` — successful on x86_64-linux.
- Launched `./result/bin/chatgpt` successfully on NixOS.
- `nixfmt --check` passed for the changed Nix files.
- `bash -n` passed for both update scripts.
- Tested the Linux updater's no-change path and a simulated version/hash update.
- Confirmed the original Darwin package configuration is preserved at the source level; no macOS build was performed.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571829
base-commit: 6dc4903206e153f20d0bf2a3c192b5860d4fdb77
