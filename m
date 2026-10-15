From: "boborbt" <boborbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vorssaint: init at 3.4.1
Date: Thu, 15 Oct 2026 18:19:55 +0000
Message-ID: <574546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574546
X-GitHub-Login: boborbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Vorssaint, a macOS menu bar toolkit for Apple Silicon Macs, to Nixpkgs.

The package uses the official upstream release DMG:

- Homepage: https://github.com/vorssaint/vorssaint-utils
- Release: https://github.com/vorssaint/vorssaint-utils/releases/tag/v3.4.1

The derivation extracts the DMG with `undmg` and installs the complete upstream `Vorssaint.app` bundle under `$out/Applications/`. Home Manager can then expose the bundle through its Darwin application handling. Nix fixup is
 disabled to avoid rewriting the bundle and invalidating its upstream code signature.

This PR was prepared with assistance from an LLM. I reviewed the resulting Nix code and verified the package and application bundle checks below.

## Verification
```sh
nix-build -A vorssaint
codesign --verify --deep --strict --verbose=2 \
  result/Applications/Vorssaint.app
```
The application bundle reports:
```text
result/Applications/Vorssaint.app: valid on disk
result/Applications/Vorssaint.app: satisfies its Designated Requirement
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

The package installs a GUI application bundle and does not provide a CLI binary
under `result/bin/`. No package-specific or NixOS tests are applicable.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574546
base-commit: 714f0f14e95f6e8243453a9f26d20489a8c33fc5
