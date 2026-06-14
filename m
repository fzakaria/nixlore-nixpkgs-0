From: "l1n" <l1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.pynput: unbreak on darwin; add pyobjc-framework-{CoreText,ApplicationServices}
Date: Sun, 14 Jun 2026 07:53:47 +0000
Message-ID: <531586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531586
X-GitHub-Login: l1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`python3Packages.pynput` is marked `broken = stdenv.hostPlatform.isDarwin`. The root cause is missing dependencies: pynput's macOS backend (`pynput/_util/darwin.py`) does `import HIServices` and uses Quartz/AppKit/CoreFoundation, but the derivation added no pyobjc dependencies on darwin. The two frameworks it needs weren't packaged at all:

- `pyobjc-framework-ApplicationServices` (provides the `HIServices` module) — was missing
- `pyobjc-framework-CoreText` (a dependency of ApplicationServices) — was missing

This PR:

1. packages `pyobjc-framework-CoreText` (modeled on the existing `pyobjc-framework-Quartz`),
2. packages `pyobjc-framework-ApplicationServices`,
3. adds those two frameworks to `pynput`'s darwin `propagatedBuildInputs` and removes the `broken` flag.

### Testing

Built and import-checked on `aarch64-darwin`:

- `python3Packages.pyobjc-framework-CoreText` — builds, `pythonImportsCheck = [ "CoreText" ]` passes
- `python3Packages.pyobjc-framework-ApplicationServices` — builds, `pythonImportsCheck = [ "ApplicationServices" "HIServices" ]` passes
- `python3Packages.pynput` — `from pynput import keyboard, mouse` succeeds and `HIServices.AXIsProcessTrusted()` returns a value

## Things done

- Built on platform(s)
  - [x] aarch64-darwin
  - [ ] x86_64-darwin
  - [ ] x86_64-linux (unaffected — Linux path unchanged)
  - [ ] aarch64-linux
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (N/A — uses system frameworks like the other pyobjc packages)
- [x] Tested compilation of all packages that depend on this change using `nix-build`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
**Automation disclosure:** This pull request summary was drafted with Claude Code (model: Claude Opus 4.8) and reviewed by the submitter, who is accountable for it. Per-commit AI assistance is disclosed via `Assisted-by:` trailers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531586
base-commit: 86ab56c5680e27f7536d666f11620122f81b87a6
