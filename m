From: "magic0whi" <magic0whi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] nuclear: 0.6.48 -> 1.39.1
Date: Thu, 21 May 2026 17:57:36 +0000
Message-ID: <522744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates Nuclear to version 1.37.3 and fundamentally overhauls how the application is packaged in Nixpkgs.  Which has new UI design and MCP support.

**Key Changes:**
- **Built from Source (Tauri):**  The package has been rewritten to build directly from source using `rustPlatform.buildRustPackage` and `fetchPnpmDeps` according to the Nixpkgs Manual, moving away from wrapping a pre-built x86-only AppImage.
- **Expanded Platform Support:** Because it's now built from source, platform support has been successfully expanded from `x86_64-linux` only to all Linux and Darwin architectures supported by the dependencies.
- **Tauri Configuration Adjustments:** Disabled Tauri's built-in updater and macOS codesigning inside `tauri.conf.json` using `jq` during the `postPatch` phase to adhere to Nixpkgs build standards. (Ref: [pkg/gale#L62-63](https://github.com/NixOS/nixpkgs/blob/8d0a7d4c0437cc1e5349d3dabde379c5e2a66305/pkgs/by-name/ga/gale/package.nix#L62-L63), [pkg/dorion#L133-L137](https://github.com/NixOS/nixpkgs/blob/5c7be848cb14e999948350839a2d9b28eb1133b2/pkgs/by-name/do/dorion/package.nix#L133-L137))
- **Executable Name Change:** Updated `meta.mainProgram` from `nuclear` to `nuclear-music-player` to correctly reflect the new binary output.
- **Automation:** Added `nix-update-script` to `passthru.updateScript` for easier future maintenance.

Previous:
I'm too lazy to take screenshot on an old version, volunteers are welcom.
Current:
https://github.com/user-attachments/assets/696b4729-e915-48cc-8f1d-cdd9ab8fe5f6

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `9b019f85ec3c3458d5bd9421b7a86fc2d355626f`

## References

- [nixos/tests/stirling-pdf-desktop.nix](https://github.com/NixOS/nixpkgs/blob/07edef9b4d7e12a3af5af4eec4075cd52d7ef85a/nixos/tests/stirling-pdf-desktop.nix)
- https://nixos.org/manual/nixpkgs/stable/#tauri-hook
- [pkgs/by-name/ga/gale/package.nix](https://github.com/NixOS/nixpkgs/blob/07edef9b4d7e12a3af5af4eec4075cd52d7ef85a/pkgs/by-name/ga/gale/package.nix#L63)
- [pkgs/by-name/do/dorion/package.nix](https://github.com/NixOS/nixpkgs/commit/687fe3c6346172edb78fa0116860c4af1109b5fc)

## AI Disclosure

I used Claude Sonnet 4.6 to assist in

- Generating the commit messages

I used Gemini 3.1 Pro to assist in

- Generating the PR messages
- First version of rewrite to build from source.
- Ideas of mock `xattrs`
- Preliminary version of the test unit, referencing the existing nixos/tests/vscodium.nix

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nuclear

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/522744
base-commit: 5c58820b34aaac47d1d116ffb1f271a8bfd068f4
