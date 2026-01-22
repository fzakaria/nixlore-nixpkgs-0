From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Thu, 22 Jan 2026 22:11:37 +0000
Message-ID: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## vscode-extensions: add opt-in Marketplace signature verification

Adds **opt-in** cryptographic signature verification for VS Code Marketplace extensions, honoring the same signing contract VS Code enforces as a layer alongside hash pinning.

It is designed to **not disrupt the free build path**: verification uses Microsoft's unfree `vsce-sign`, so it is off by default and is never pulled into the default extension build, Hydra, or vscodium. Unfree is only ever reached through an explicit opt-in.

### Relates to #522775

While resolving merge conflicts for this work I found it is possible to update to and install an extension whose signature is unavailable. #522775 filters those out via marketplace metadata; this PR adds actual cryptographic verification of the signature itself.

### How it works

**Pinning (always free).** Setting `signatureHash` on `mktplcRef` fetches and pins the extension's signature archive (a fixed-output derivation) alongside the VSIX `hash`. This alone pulls nothing unfree.

**Build-time verification (opt-in).** Set `verifySignature = true` on an extension, or `vscodeExtensions.verifySignature = true` in nixpkgs config to cover every signed extension. The build then verifies the VSIX against its signature with `vsce-sign` in `preUnpackHooks`. Because `vsce-sign` is unfree it is off by default, so signed extensions stay free-buildable on Hydra and usable with vscodium. It is also skipped automatically when the `vscode` package does not expose `passthru.hasVsceSign = true` (e.g. vscodium), keeping that path free regardless of the flag.

**Update-time verification.** The update script and the build hook share one verifier (`verify-vsix-signature.sh`), so both honor the same `vsce-sign` invocation and exit codes. `--with-signature` fetches, adds, and verifies `signatureHash` on every platform (cross-arch from a single host); `--skip-verify` populates hashes without verifying. Both are also accepted via `VSCODE_EXTENSION_WITH_SIGNATURE` / `VSCODE_EXTENSION_SKIP_VERIFY` env vars, since `nix-update`/`update.py` pass the environment through but cannot forward CLI flags. Verification respects the ambient unfree policy and never forces `allowUnfree`.

Routine updates auto-detect and refresh an existing `signatureHash` **without** verifying, so automated updaters such as r-ryantm keep signatures current without pulling the unfree `vsce-sign`.

### What changed

- **New `verify-vsix-signature.sh`** shared verifier (single source of truth) wrapping `vsce-sign verify` with exit-code handling.
- **`verify-vsix-signature-setup-hook.sh`** thin `preUnpackHooks` wrapper around the shared verifier.
- **`vscode-utils.nix`** `verifySignature` (per-extension or global `config.vscodeExtensions.verifySignature`) gates the hook; `signatureArchive` is fetched from `signatureHash`; exports `vsceSignExe` for the update script.
- **`vscode_extension_update.py`** `--with-signature`/`--skip-verify` (and env equivalents), per-platform update time verification, `--force` to re-fetch on unchanged versions, auto-detect/refresh of existing hashes without verifying.
- **`vscode` (`generic.nix`/`vscode.nix`)** `passthru.hasVsceSign`.

### Usage

Opt in per extension:
```nix
mktplcRef = {
  publisher = "example";
  name = "extension";
  version = "1.0.0";
  hash = "sha256-...";
  signatureHash = "sha256-...";  # pins the signature
};
# ...
verifySignature = true;          # verify at build time
```

Manage signatures with the update script:

```bash
# Add + verify a signature (needs unfree allowed for vsce-sign)
vscode-extension-update vscode-extensions.publisher.name --with-signature

# Through nix-update / passthru.updateScript (cannot forward flags):
VSCODE_EXTENSION_WITH_SIGNATURE=1 nix-update --use-update-script vscode-extensions.publisher.name
```

## Verification in action
Passing build `verifySignature = true`:
```
Running phase: unpackPhase
Verifying VSIX signature...
Signature verification: PASSED
```

A VSIX that does not match its signature (the case
hash-pinning alone cannot catch) fails the build:
```
Verifying VSIX signature...
Signature verification: FAILED (exit code: 30)
ERROR: Package integrity check failed - contents don't match signature
```

Cross-arch update-time verification: a darwin-arm64 VSIX verifies
PASSED on an x86_64-linux host, so one machine can verify all
platforms.

## Backwards compatibility
Fully backwards compatible. Extensions without signatureHash are
unchanged. Extensions with signatureHash but no verifySignature build
exactly as before (free), with the signature pinned and verifiable on
demand. No extension is forced to pull vsce-sign unless it (or the
user's config) opts in.

---

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482821
base-commit: 5f7b5b2ba2c49e43b7603cf0166efca14c9ec609
