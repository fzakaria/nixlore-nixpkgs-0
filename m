From: "YoumingXK" <YoumingXK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hatoba: init at 0.8.6
Date: Thu, 19 Nov 2026 08:20:19 +0000
Message-ID: <590274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590274
X-GitHub-Login: YoumingXK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds [Hatoba](https://hatoba.fog.moe), an MIT-licensed desktop SSH/SFTP/Telnet
client with an AI assistant and end-to-end encrypted sync through the user's own
Cloudflare account.

Upstream publishes Windows, Linux and (experimental) macOS binaries and has no
Nix support. This builds from source:

- the Tauri 2 frontend is built with pnpm (`fetchPnpmDeps`),
- `scripts/worker/bundle.mjs` bundles the optional sync Worker with wrangler,
  using its own dependency tree in `workers/sync` (`fetchNpmDeps` with
  `npmRoot`),
- the Rust workspace is built with `cargo-tauri.hook`, which produces the same
  `.deb` layout the upstream release ships (`Hatoba`, `hatoba-cli`, desktop
  entry, icons).

Three notes for reviewers:

1. `bundle.createUpdaterArtifacts` is patched off. A Nix build has no upstream
   release signing key, and the update artifacts only make sense for upstream's
   release channel.
2. The Worker bundle step normally runs `npm ci` in `workers/sync`; with
   `npmDeps`/`npmConfigHook` the dependencies are already installed, so the
   command is changed to pass `--no-install`.
3. `libayatana-appindicator` is loaded with `dlopen()`, so `autoPatchelfHook`
   cannot see it; it is added to the wrapper's `LD_LIBRARY_PATH`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `/etc/nix/nix.conf`? N/A
- [ ] Tested, as applicable:
  - [ ] `nix-shell -p nixpkgs-review --run "nixpkgs-review pr <PR_NUMBER>"`
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review pr <PR_NUMBER>"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Tested with `nixpkgs-review`
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

## Verification

- `nix-build -A hatoba` on `master` at `aebc4f9c8`: succeeds.
- `./result/bin/Hatoba` starts, the window is created and stays up; no missing
  shared libraries.
- `./result/bin/hatoba-cli --help` and `hatoba hosts` work.
- The build log shows `Worker 0.1.3 bundled to .../gen/worker/bundle.json`, and
  the bundle is embedded in the binary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590274
base-commit: 8c0f92ab27c7363dfb3da9d791dca4093e20d19b
