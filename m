From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode-browse: init at 0.1.5
Date: Sun, 08 Nov 2026 20:40:40 +0000
Message-ID: <585097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Browse](https://github.com/anomalyco/browse) 0.1.5, a CLI/MCP server that controls an existing Chromium-family browser through an extension.

Since 0.1.1 upstream ships the CLI as native Rust binaries published as separate per-platform npm packages (`@opencode/browse-linux-x64`, `-linux-arm64`, `-darwin-x64`, `-darwin-arm64`); the main `@opencode/browse` package is only a Node.js launcher with `optionalDependencies` on them. This package fetches the native binary for the host platform directly, so no Node.js runtime is needed at run time. Linux builds use `autoPatchelfHook` and link against `stdenv.cc.cc.lib`.

The wrapper sets `OPENCODE_BROWSER_AUTO_UPDATE=off` so Nix owns updates. `installCheckPhase` asserts the CLI version and the MCP `initialize` handshake response. All four platform tarballs are MIT-licensed, and `meta.sourceProvenance` marks the package as `binaryNativeCode`.

## Platforms

`x86_64-linux`, `aarch64-linux`, `x86_64-darwin`, `aarch64-darwin`. Upstream also publishes `windows-x64` and `-musl` Linux variants, which are not packaged here.

## Testing

- `nix-build . -A opencode-browse` passes on x86_64-linux (NixOS), including `installCheckPhase` inside the build sandbox: `--version` prints `0.1.5`, and the MCP `initialize` response is asserted with `jq` (`serverInfo.name == "browse"`, `serverInfo.version == "0.1.5"`).
- Smoke-tested the built binary: `browse --version` prints `0.1.5` and `browse mcp` answers the `initialize` request.
- `OPENCODE_BROWSER_AUTO_UPDATE=off` matches the values the binary accepts (`on`/`notify`/`off`), so the self-updater stays off.
- `nixfmt --check` and `nixpkgs-vet` pass locally on the current head.
- End-to-end browser extension pairing: not tested (requires a graphical session).

## CI

Local lint, evaluation and the x86_64-linux build pass on 0.1.5. On the current head all GitHub Actions checks pass: lint (treefmt, parse, nixpkgs-vet, owners, commits) and evaluation for `x86_64-linux`, `aarch64-linux` and `aarch64-darwin`. A native Darwin build of this package has not been run locally (no Darwin machine); the derivation is portable and Darwin evaluation passes, but the actual Darwin package build remains to be confirmed by the Darwin builders.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (`Assisted-by:` trailers on commits).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR.
  - [ ] Package tests at `passthru.tests`.
  - [ ] NixOS tests in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

**AI assistance:** The package and PR description were drafted with ChatGPT (GPT-6); review fixes, the Rust-binary rework and local build testing were done with GLM (Z.ai); the 0.1.5 update was done with DeepSeek V4.1 Flash (OpenCode). Commits carry `Assisted-by:` trailers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585097
base-commit: c596b9071530a51d600868ace6490ff1edb4d1cd
