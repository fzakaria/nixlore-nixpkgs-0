From: "arthikek" <arthikek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage results in 0-byte Cargo.toml in vendored dependencies for pgvectorscale (Nix Store Corruption)
Date: Fri, 25 Jul 2025 12:15:00 +0000
Message-ID: <428298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428298
X-GitHub-Login: arthikek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem Description
I am attempting to build a PostgreSQL extension, pgvectorscale, using pgrx and nixpkgs. The build consistently fails during the Cargo build phase with an error indicating that Cargo.toml files for several vendored dependencies are empty (0 bytes). My custom diagnostic script confirms this store corruption:

=== ROOT CAUSE ANALYSIS ===
Vendor source: /nix/store/b4xi0pq9cfk5q7dw7idvcb41slpvp7xn-cargo-vendor-dir

=== TESTING KEY PACKAGES ===
shlex-1.3.0 -> /nix/store/m2a7r5i890iyn565z8cfgbdcf5wbdlyg-shlex-1.3.0
  Cargo.toml: 0 bytes
  ❌ Empty file
cc-1.2.30 -> /nix/store/zvm7yvp3b8xiijv23gdxhswhr6mzibky-cc-1.2.30
  Cargo.toml: 0 bytes
  ❌ Empty file

=== SUMMARY ===
Total items in vendor dir: 310
Total symlinks (packages): 310
Working packages: 290
Broken packages: 20
Non-symlink items: 0

=== CORRUPTED PACKAGES LIST ===
Cargo.lock
cc-1.2.30
clap-cargo-0.14.1
serde_cbor-0.11.2
shlex-1.3.0
siphasher-1.0.1
sptr-0.3.2
stable_deref_trait-1.2.0
supports-color-2.1.0
syn-1.0.109
tap-1.0.1
tinytemplate-1.2.1
tinyvec_macros-0.1.1
unarray-0.1.4
unescape-0.1.0
utf8_iter-1.0.4
walkdir-2.5.0
wasite-0.1.0
winapi-0.3.9
windows-core-0.52.0

❌ NIX STORE CORRUPTION CONFIRMED
Packages in Nix store have 0-byte Cargo.toml files

### Key Findings
**Corruption Rate**: 20 out of 310 packages (~6.5%) have 0-byte Cargo.toml files in their Nix store derivations.
**Pattern Analysis**: The corrupted packages show an alphabetical clustering, with most being in the latter half of the alphabet (s, t, u, w), suggesting the corruption may occur during sequential processing of packages in the cargo vendor process.
**Store Path Corruption**: The individual Nix store packages themselves contain the corrupted files - this is not a symlink or copying issue, but corruption at the source derivation level.

### Context (PGRX requirement for Cargo.toml)
pgrx, the framework used for building PostgreSQL extensions in Rust, requires access to and parsing of these Cargo.toml files at runtime during its build/packaging steps (e.g., for cargo metadata introspection and metadata generation). This is why the absence or corruption of these files is a critical blocking issue for the build.


### Steps to Reproduce

1. Clone my repository containing the Nix configuration:
```

  git clone https://github.com/arthikek/postgres.git
  cd postgres
  nix build .#psql_17/exts/pgvectorscale

```
All the faulthy code is in postgres/nix/cargo-pgrx and in postgres/nix/ext/pgvectorscale.nix

### Expected Behavior
The build should complete successfully, with all vendored Cargo.toml files correctly populated with their manifest content.
### Actual Behavior
The build fails during the buildPhase, with 20 out of 310 vendored dependencies having 0-byte Cargo.toml files in their Nix store derivations.
Environment Information

Nix version: nix-env (Nix) 2.15.1 (please update with your version)
Platform: WSL2 (Ubuntu) (please update with your platform)
Nixpkgs: Please specify your nixpkgs version/channel
Storage: Local disk (please specify if network filesystem)

### Additional Analysis
The corruption appears to happen during the cargo vendor process itself, not during our build. The alphabetical clustering of corrupted packages suggests a systematic failure during sequential package processing, possibly due to:

Resource exhaustion (disk space, memory)
Network timeouts during package downloads
Interrupted vendor tarball creation process

This affects critical build tools (cc, shlex) and various utility crates, making it impossible to complete Rust builds that depend on these packages.
Any insights or guidance on why Cargo.toml files for some dependencies are being created as empty files in the Nix store would be greatly appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428298
