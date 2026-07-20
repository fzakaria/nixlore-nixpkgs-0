From: "eztakesin" <eztakesin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: fix darwin ripgrep path for VS Code >= 1.129
Date: Mon, 20 Jul 2026 16:11:42 +0000
Message-ID: <543899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543899
X-GitHub-Login: eztakesin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VS Code 1.129 changed the darwin app layout: `node_modules` moved back into `app.asar`, with native binaries shipped in `node_modules.asar.unpacked/` (the pre-1.94 layout). `generic.nix` still chmods the bundled ripgrep at the old `node_modules/` path, so vscode 1.129.1 fails to build on darwin:

```
chmod: cannot access 'Contents/Resources/app/node_modules/@vscode/ripgrep-universal/bin/darwin-arm64/rg': No such file or directory
```

The layout change was verified against the central-directory listings of the official `darwin-arm64` zips from update.code.visualstudio.com:

| version | ripgrep path |
| ------- | ------------ |
| 1.128.0, 1.128.1 | `node_modules/@vscode/ripgrep-universal/bin/darwin-arm64/rg` |
| 1.129.0, 1.129.1 | `node_modules.asar.unpacked/@vscode/ripgrep-universal/bin/darwin-arm64/rg` |

so the new path is gated on `lib.versionAtLeast vscodeVersion "1.129.0"`. Linux is unaffected: its asar is already extracted by the existing save-as-root fixup, so `resources/app/node_modules` stays valid there.

With the fix, vscode 1.129.1 builds on aarch64-darwin and the bundled `rg` ends up with its executable bit set (`-r-xr-xr-x`). The equivalent change has been running as a local overlay on the submitter's machine (aarch64-darwin, macOS 27 beta).

**Automation/AI disclosure:** this change was prepared with the assistance of Claude Code (model: Claude Fable 5); the submitter reviewed the diff and the build/functionality evidence above. The commit carries the corresponding `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543899
base-commit: 47e336d2c0f488d1a7a1a3272be2c832ff0da3fc
