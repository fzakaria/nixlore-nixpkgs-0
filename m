From: "floppymonster" <floppymonster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-lumo: init at 0.5.11
Date: Thu, 10 Dec 2026 21:54:18 +0000
Message-ID: <589916.c7601750089@nixpkgs.nixlore.dev>
In-Reply-To: <589916@nixpkgs.nixlore.dev>
References: <589916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589916#issuecomment-7601750089
X-GitHub-Login: floppymonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215418.eyikRRU1hJdQNCWM3fk5LbJg1IPJ2478eqJly5G6kTE@z>

Not working out of the box,

This is my work around:
```nix
let
  protonLumoSrc = pkgs.fetchFromGitHub {
    owner = "WitteShadovv";
    repo = "nixpkgs";
    rev = "776163352708619fa4f2b7494d324b9a195bb4db"; # nixpkgs PR #589916: proton-lumo init
    sha256 = "09a36nznypjfvgn7pmcbp5l6v46z7hsbggi366iadzxs7aybbi2g";
  };
  proton-lumo = (pkgs.callPackage "${protonLumoSrc}/pkgs/by-name/pr/proton-lumo/package.nix" { }).overrideAttrs (old: {
    # Upstream bug in lumo-desktop: the Tauri deb-bundler expects a binary named
    # `test_mcp_server` (underscore), but Cargo builds it as `test-mcp-server`
    # (hyphen, per Cargo.toml's explicit [[bin]] name override), and it's never
    # compiled during the release build (checkFeatures only covers `cargo test`).
    # Verified locally (nix-build succeeds with this); reported upstream in
    # https://github.com/NixOS/nixpkgs/pull/589916.
    preBuild = (old.preBuild or "") + ''
      npm run build:webview
      node scripts/build-tools-helper.mjs
      export CARGO_TARGET_DIR="$(pwd)/target"
      pushd "$cargoRoot"
      cargo build --offline --release --target x86_64-unknown-linux-gnu --bin test-mcp-server --features test-utils
      popd
      cp "$CARGO_TARGET_DIR/x86_64-unknown-linux-gnu/release/test-mcp-server" \
         "$CARGO_TARGET_DIR/x86_64-unknown-linux-gnu/release/test_mcp_server"
    '';
  });
```
full configuration.nix code that is working as of today 10-dec-2026

still some warnings, but functional:
Compiling croner v4.0.1
warning: lumo@0.5.11: STATIC_VCRUNTIME is deprecated; use build.windows.staticVCRuntime in tauri.conf.json or tauri_build::WindowsAttributes::static_vc_runtime instead.
   Compiling keyring v3.6.3
   Compiling open v5.4.0
   Compiling mail-parser v0.11.8
   Compiling gdk-pixbuf v0.18.5
   Compiling pango v0.18.3
   Compiling soup3 v0.5.0
   Compiling x11rb v0.13.2
   Compiling global-hotkey v0.8.0
   Compiling gdk v0.18.2
   Compiling gdkx11 v0.18.2
   Compiling rustls-webpki v0.103.15
   Compiling tokio-rustls v0.26.4
   Compiling rustls-platform-verifier v0.7.0
   Compiling hyper-rustls v0.27.9
   Compiling lettre v0.11.23
   Compiling reqwest v0.13.4
   Compiling webkit2gtk v2.0.2
   Compiling tao v0.37.3
   Compiling libappindicator v0.9.0
   Compiling tauri-plugin-single-instance v2.4.3
warning: variable does not need to be mutable
   --> src/tools/path_guard.rs:164:9
    |
164 |     let mut dirs: Vec<PathBuf> = [
    |         ----^^^^
    |         |
    |         help: remove this `mut`
    |
    = note: `#[warn(unused_mut)]` (part of `#[warn(unused)]`) on by default

warning: variant `NotDetermined` is never constructed
  --> src/notifications.rs:24:5
   |
23 | pub enum NotificationPermission {
   |          ---------------------- variant in this enum
24 |     NotDetermined,
   |     ^^^^^^^^^^^^^
   |
   = note: `NotificationPermission` has a derived impl for the trait `Clone`, but this is intentionally ignored during dead code analysis
   = note: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

warning: `lumo` (lib) generated 2 warnings (run `cargo fix --lib -p lumo` to apply 1 suggestion)

<\details>

and some claude analsys

claude:
**Build failure on NixOS 26.05, root cause + tested fix: binary name mismatch (`test-mcp-server` vs `test_mcp_server`)**

*(Disclosure: this report was put together with AI-assisted analysis — I had Claude dig through the build log, the upstream source, and the `cargo-tauri.hook` source, then iteratively test candidate fixes with `nix-build` until one actually produced a working package. Flagging that up front so you can weigh it accordingly; happy to verify anything further myself.)*

Building this on NixOS 26.05 ("Yarara") via `pkgs.callPackage` on commit `776163352708619fa4f2b7494d324b9a195bb4db` fails during the Tauri deb-bundling step:
```
Error failed to bundle project Failed to build data folders and files: Failed to copy binary from
"/build/source/target/x86_64-unknown-linux-gnu/release/test_mcp_server" to
".../data/usr/bin/test_mcp_server": "/build/source/target/x86_64-unknown-linux-gnu/release/test_mcp_server" does not exist
error: Cannot build '.../proton-lumo-0.5.11.drv'.
```
**Root cause (confirmed, not guessed):** `src-tauri/Cargo.toml` declares a second `[[bin]]`, source file `src/bin/test_mcp_server.rs` (underscore), but with an explicit `name = "test-mcp-server"` override (hyphen). It's gated behind the `test-utils` feature, which `package.nix` only enables via `checkFeatures` (test phase) — never during the actual release build that gets bundled. So two separate things need fixing, and I verified both in isolation before combining them:

1. `test-utils` needs to be enabled during the **build**, not just `checkFeatures`. Enabling it via the standard `buildFeatures` attribute had *no effect* — `cargo-tauri.hook`'s `hook.sh` only reads `cargoBuildFeatures` (confirmed by reading `pkgs/by-name/ca/cargo-tauri/hook.sh`), and this package sets `__structuredAttrs = true`, so the generic `buildFeatures` alias doesn't get wired through.
2. Even with the feature correctly enabled, the bundler still fails — because it's looking for **`test_mcp_server`** (underscore), while cargo actually produces **`test-mcp-server`** (hyphen, per the explicit `name` override in `Cargo.toml`). The bundler isn't reading the binary name from Cargo — it's expecting the literal source-file-derived name.

I verified the full chain locally with an `overrideAttrs` that:
- runs `npm run build:webview && node scripts/build-tools-helper.mjs` (replicating Tauri's own `beforeBuildCommand`, needed because the shared `lumo` lib embeds frontend JS via `include_str!` and nothing else had produced `dist/` yet at that point),
- then `cargo build --offline --release --target x86_64-unknown-linux-gnu --bin test-mcp-server --features test-utils`,
- then copies the result to `test_mcp_server` (the name the bundler expects),
- and only then lets `tauriBuildHook` run as normal.

With that in place, the build completes end-to-end — `nix-build` exits 0 and `bin/` contains both `lumo-desktop` and a correctly-wrapped `test_mcp_server`.

**Suggested fix for the PR**, roughly:
```nix
preBuild = ''
  npm run build:webview
  node scripts/build-tools-helper.mjs
  export CARGO_TARGET_DIR="$(pwd)/target"
  pushd "$cargoRoot"
  cargo build --offline --release --target x86_64-unknown-linux-gnu --bin test-mcp-server --features test-utils
  popd
  cp "$CARGO_TARGET_DIR/x86_64-unknown-linux-gnu/release/test-mcp-server" \
     "$CARGO_TARGET_DIR/x86_64-unknown-linux-gnu/release/test_mcp_server"
'';
```
This is a workaround, not a real fix — the cleanest long-term fix is upstream, in `lumo-desktop` itself: either rename the `[[bin]]` target to match what the bundler/tauri config expects, or fix whatever in the bundle config is referencing the underscore name. Happy to open that upstream issue if useful, or to turn the above into an actual diff on this PR if you'd rather land something now and clean it up later.
