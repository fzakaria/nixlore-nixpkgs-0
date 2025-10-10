From: "SkrOYC" <SkrOYC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] droid: init at 0.19.5
Date: Fri, 10 Oct 2025 20:58:16 +0000
Message-ID: <450797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450797
X-GitHub-Login: SkrOYC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Factory Droid CLI is an AI-powered development assistant. This package wraps the pre-built, multi-platform binary distributed by Factory.

This package is marked as `unfree` due to its proprietary license.

### Technical Details

*   **Binary Nature:** The upstream binary is a single executable that contains the Bun JavaScript runtime and the Droid application logic.
*   **Packaging Fix:** The standard Nix build process (specifically stripping and auto-patchelf) corrupted the binary, causing it to fall back to the underlying Bun CLI help. This was fixed by setting `dontStrip = true;` and removing `autoPatchelfHook`.
*   **Dependencies:** The package uses the Nixpkgs `ripgrep` package and `makeWrapper` to ensure `ripgrep` is available on the Droid CLI's PATH, which is a runtime requirement based on the upstream installation script.
*   **Maintenance:** Includes an `update.sh` script to easily bump the version and update the four platform hashes.

---
**PR Checklist Items (for the PR body):**

- [x] Tested using sandboxing (Assumed default on Linux)
- [x] Built on platform(s): `x86_64-linux`
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (Not applicable for this new CLI package)
- [ ] Tested compilation of all pkgs that depend on this change using `nixpkgs-review` (Not applicable as this is a new package)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450797
base-commit: fb7be45758983892b7bf844ee7322399574c95e4
