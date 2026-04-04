From: "CristianCapsuna" <CristianCapsuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] claude-code: switch to binary distribution from GCS
Date: Sat, 04 Apr 2026 16:34:13 +0000
Message-ID: <506671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506671
X-GitHub-Login: CristianCapsuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## AI disclosure

This change was made with the help of Claude Code using Opus 4.6 with high effort. I have tested it on my own system and have done as much as I can with my experience to make this a high quality flake. I gladly welcome criticism and want to learn. Any advice would be greatly appreciated.

## Summary

Anthropic no longer publishes Claude Code to the npm registry (`@anthropic-ai/claude-code`).
The new distribution is a pre-built binary downloaded from a GCS bucket, as described in
[Anthropic's official install.sh](https://docs.anthropic.com/en/docs/agents-and-tools/claude-code/overview).

This PR replaces the broken `buildNpmPackage`-based package with a `stdenvNoCC.mkDerivation`
that downloads the pre-built binary via `fetchurl`.

### Why not autoPatchelfHook?

Claude Code is a Bun Single Executable Application (SEA) — Bun embeds the application
bytecode at a fixed offset inside the ELF binary. `autoPatchelfHook` rewrites the ELF
interpreter and RPATH, modifying the binary layout (observed: 560 bytes smaller), which
shifts the embedded bytecode offsets. Bun can no longer locate its application code and
falls back to behaving as a plain Bun runtime.

Instead, on Linux the unmodified binary is installed to `$out/libexec/claude` and a
wrapper in `$out/bin/claude` invokes it through the Nix store's dynamic linker directly:

    exec <nix-store>/ld-linux-x86-64.so.2 \
      --library-path <nix-store>/glibc/lib \
      $out/libexec/claude "$@"

On macOS, the Mach-O binary is installed directly — no patching needed.

### Other changes

- `package-lock.json` deleted — no longer needed without `buildNpmPackage`
- `update.sh` rewritten to fetch version and checksums from the GCS manifest
- `sourceProvenance` changed from `binaryBytecode` to `binaryNativeCode`
- `versionCheckHook` passes (`claude --version` reports e.g. `2.1.92 (Claude Code)`)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `claude --version` returns `2.1.92 (Claude Code)`
  - `claude --help` shows Claude Code help (not Bun help)
  - Binary in `$out/libexec/claude` is byte-identical to the GCS download (no ELF modifications)
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
    - This is a major change: the package source switches from npm to Anthropic's GCS binary distribution, and the build mechanism changes from `buildNpmPackage` to `stdenvNoCC.mkDerivation` with a dynamic linker wrapper.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/506671
base-commit: a1b8933f91bf18cf4b61c477f776bb6c8fb0dd35
