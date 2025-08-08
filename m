From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.24.0 -> 0.24.1
Date: Fri, 08 Aug 2025 19:46:33 +0000
Message-ID: <431844.c3169117739@nixpkgs.nixlore.dev>
In-Reply-To: <431844@nixpkgs.nixlore.dev>
References: <431844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431844#issuecomment-3169117739
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/d9l5i081si42zfspi354p867l9yfk7gl-rerun-0.24.1.drv' failed with exit code 1;
       last 25 log lines:
       >      | |__________^
       >      |
       >      = note: `#[warn(unused_must_use)]` on by default
       > help: use `let _ = ...` to ignore the resulting value
       >      |
       > 1210 |         let _ = streams_tree_data.visit(ctx, entity_db, |entity_or_component| {
       >      |         +++++++
       >
       > warning: function `is_docker` is never used
       >   --> crates/viewer/re_viewer/src/docker_detection.rs:29:8
       >    |
       > 29 | pub fn is_docker() -> bool {
       >    |        ^^^^^^^^^
       >    |
       >    = note: `#[warn(dead_code)]` on by default
       >
       > Web viewer .wasm built in 251.3s
       >
       > Generating JS bindings for wasm…
       > Error: Failed to run wasm-bindgen: cannot import from modules (`env`) with `--no-modules`. This is often because some dependency is calling `std::time::Instant::now()` or similar. You can try diagnosing this with:
       > wasm2wat /build/source/target_wasm/wasm32-unknown-unknown/web-release/re_viewer.wasm | rg '"env"'
       > wasm2wat /build/source/target_wasm/wasm32-unknown-unknown/web-release/re_viewer.wasm | rg 'call .now\b' -B 20
       >
       > You can also try https://rustwasm.github.io/twiggy/usage/command-line-interface/paths.html#twiggy-paths
       >
       For full logs, run:
         nix log /nix/store/d9l5i081si42zfspi354p867l9yfk7gl-rerun-0.24.1.drv
```
