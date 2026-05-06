From: "BartWaardenburg" <BartWaardenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fallow: init at 2.101.0
Date: Wed, 06 May 2026 09:36:35 +0000
Message-ID: <517241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517241
X-GitHub-Login: BartWaardenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`?
  - [ ] sandboxing enabled
  - [x] sandboxing disabled
- [x] Tested, as applicable:
  - `nix-build -A fallow --no-out-link`
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Tested basic functionality of all binary files (install check verifies `fallow --version`)
- [x] Ensured that the package builds without network access during build
- [ ] Determined the impact on package closure size
- [x] Fits CONTRIBUTING.md.

## Notes

Adds `fallow`, a Rust-native codebase analyzer for TypeScript and JavaScript projects.

The package builds from the GitHub release tag instead of the crates.io crate because the upstream test suite references repository-level files. The derivation initializes `$TMPDIR` as a parent Git repository before checks so temporary fixture projects can exercise hotspot analysis the same way they do in a normal checkout.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517241
base-commit: c912c5aecad8b6c7570a299c0db6d5b37b8daa79
