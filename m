From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vite-plus: init at 1.1.0
Date: Sun, 11 Oct 2026 21:34:02 +0000
Message-ID: <533925.c6114022649@nixpkgs.nixlore.dev>
In-Reply-To: <533925@nixpkgs.nixlore.dev>
References: <533925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533925#issuecomment-6114022649
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this out.

Below is text written by Claude Opus 5.5...

---

### `checkPhase` fails in the Linux build sandbox

Building `vite-plus` from this PR fails on `x86_64-linux` with the sandbox enabled. One test needs network access:
```
---- shim::dispatch::tests::test_resolve_with_cache_resolves_partial_env_version stdout ----

thread 'shim::dispatch::tests::test_resolve_with_cache_resolves_partial_env_version' (9282) panicked at crates/vp_global_cli/src/shim/dispatch.rs:1503:63:
called `Result::unwrap()` on an `Err` value: "Failed to download Node.js runtime: Failed to download from https://nodejs.org/dist/index.json: error sending request for url (https://nodejs.org/dist/index.json): client error (Connect): dns error: error resolving DNS: failed to lookup address information: Temporary failure in name resolution"

test result: FAILED. 406 passed; 1 failed; 0 ignored; 0 measured; 96 filtered out; finished in 5.62s
```
The test sets `VP_NODE_VERSION=22` with an empty, temporary `VP_HOME`. To turn the partial version `22` into an exact one, `resolve_with_cache` has to fetch `https://nodejs.org/dist/index.json`. The sandbox has no network, so the request fails. I suspect it passed in your builds because they had network access. For example, the Nix sandbox is off by default on macOS.

**Suggested fix:** skip it alongside the other tests that fetch `index.json`:
```diff
     # Network: resolve version from nodejs.org/dist/index.json
     "--skip=commands::env::config::tests::"
     "--skip=commands::env::exec::tests::"
     "--skip=commands::env::pin::tests::"
+    "--skip=shim::dispatch::tests::test_resolve_with_cache_resolves_partial_env_version"
```
With this skip, the tests pass (`406 passed; 0 failed; 97 filtered out`), `versionCheckHook` passes, and `vp --version` runs.

### Side note: the final compile runs on one core

Upstream's release profile sets `lto = "fat"` and `codegen-units = 1`, so rustc compiles and links the final `vp` crate on a single core. `checkPhase` runs `cargo test --profile release`, which repeats that single-core step for the test binary. On a 32-core machine, the test binary's final compile was still running on one core after 1m44s.

If build time matters more than the last bit of runtime performance, Cargo's environment overrides can change this without patching `Cargo.toml`. Because the package uses `__structuredAttrs`, they have to go under `env`:
```nix
env = {
  CARGO_PROFILE_RELEASE_LTO = "thin";
  CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
};
```
With these overrides, the `vite-plus` derivation built and passed its tests in 91 seconds, with the vendored crates and npm dependencies already in the store. The binary may be slightly less optimized than upstream's release build, so this is a trade-off rather than a fix.

Environment
- PR head: `a24a5642df261683b1e2dc9b55d66fcae6a0c848`
- Platform: `x86_64-linux`, Nix 2.34.8, `sandbox = true`
- Built `legacyPackages.x86_64-linux.vite-plus` from the PR branch, unmodified, through a flake input
