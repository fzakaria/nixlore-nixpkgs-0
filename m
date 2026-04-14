From: "Arthur-Ficial" <Arthur-Ficial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apfel-ai: init at 1.0.1
Date: Tue, 14 Apr 2026 20:34:37 +0000
Message-ID: <510089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510089
X-GitHub-Login: Arthur-Ficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds `apfel-ai`, an on-device LLM command-line tool for macOS that exposes Apple's FoundationModels framework as:

1. A UNIX tool (`apfel "prompt"`, streaming via `--stream`, JSON output)
2. An OpenAI-compatible HTTP server (`apfel --serve`) — drop-in replacement for `http://localhost:11434/v1`
3. An interactive command-line chat (`apfel --chat`)

All inference is 100% on-device. No cloud, no API keys, no network.

- Homepage: https://github.com/Arthur-Ficial/apfel
- License: MIT
- Upstream release: https://github.com/Arthur-Ficial/apfel/releases/tag/v1.0.1

## Naming

The attribute `apfel` is already taken in nixpkgs by `scarrazza/apfel`, an unrelated particle-physics PDF Evolution Library. To avoid collision this package is `apfel-ai`. The binary on PATH is still `apfel`.

## Why pre-built binary

`apfel` links against Apple's FoundationModels system framework, which requires the macOS 26 ("Tahoe") SDK and Apple Silicon at build time. The nixpkgs darwin stdenv does not currently ship those prerequisites, so building from source inside a Nix sandbox is infeasible today. This derivation installs the official signed release tarball published by the maintainer, and declares `sourceProvenance = [ binaryNativeCode ]` accordingly.

When nixpkgs' darwin stdenv gains macOS 26 SDK support, this can be switched to a source build in a follow-up PR.

## Runtime requirements (Nix cannot enforce these)

- macOS 26 ("Tahoe") or later
- Apple Silicon (`aarch64-darwin`)
- Apple Intelligence enabled in System Settings → Apple Intelligence & Siri
- Siri language matching device language

These are documented in `meta.longDescription`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of the binary — `apfel --version` reports `v1.0.1` and a real on-device prompt (`apfel "say hello in three words"`) returns a coherent response when run from `result/bin/apfel` on macOS 26 with Apple Intelligence enabled.
- [ ] Ran `nixpkgs-review` on this PR. (`nix-build -A apfel-ai` succeeds locally; full `nixpkgs-review` not run — PR is new-package, only the aarch64-darwin platform is relevant and the derivation is a simple binary install.)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md].

## Maintainer

Adding myself (`arthur-ficial`, GitHub `Arthur-Ficial`) as the maintainer. I'm upstream on `Arthur-Ficial/apfel` and will keep the nixpkgs package in sync with releases via `passthru.updateScript = nix-update-script {}` plus a release-triggered bump workflow on the upstream side.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510089
base-commit: 91a301bdeb544b59a9877ef7c02ea6278f9985b0
