From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kord: drop concat_idents feature gate to fix build with rust 1.90
Date: Sat, 09 May 2026 13:27:52 +0000
Message-ID: <518380.c4412630127@nixpkgs.nixlore.dev>
In-Reply-To: <518380@nixpkgs.nixlore.dev>
References: <518380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518380#issuecomment-4412630127
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518380`
Commit: [`7adc0692da4cd1e75d969810cedcadf99540fdc8`](https://github.com/NixOS/nixpkgs/commit/7adc0692da4cd1e75d969810cedcadf99540fdc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7adc0692da4cd1e75d969810cedcadf99540fdc8..pull/518380/head))
Merge: [`742b6b834fdea00160bf91dd69f057541b6f6875`](https://github.com/NixOS/nixpkgs/commit/742b6b834fdea00160bf91dd69f057541b6f6875)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25602105895

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kord
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kord
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kord

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

Error logs: `x86_64-darwin`

kord
<pre>   Compiling rustix v0.36.9
   Compiling scopeguard v1.1.0
   Compiling futures-sink v0.3.27
   Compiling pest v2.5.6
error: failed to run custom build command for `coreaudio-sys v0.2.11`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-5841-2996869073/source/target/release/build/coreaudio-sys-d4b8b5008db3aa85/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=COREAUDIO_SDK_PATH
  cargo:rustc-link-lib=framework=AudioUnit
  cargo:rustc-link-lib=framework=CoreAudio
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS

  --- stderr

  thread &#x27;main&#x27; (252023) panicked at /nix/build/nix-5841-2996869073/kord-0.6.1-vendor/source-registry-0/proc-macro2-1.0.52/src/fallback.rs:752:9:
  &quot;enum_(unnamed_at_/nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14_4/Platforms/MacOSX_platform/Developer/SDKs/MacOSX14_4_sdk/usr/include/MacTypes_h_388_1)&quot; is not a valid Ident
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kord

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

Error logs: `aarch64-darwin`

kord
<pre>   Compiling futures-io v0.3.27
   Compiling once_cell v1.17.1
   Compiling pin-project-lite v0.2.9
   Compiling pest_meta v2.5.6
error: failed to run custom build command for `coreaudio-sys v0.2.11`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-68945-2173018241/source/target/release/build/coreaudio-sys-4edd23ea9a53ac66/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=COREAUDIO_SDK_PATH
  cargo:rustc-link-lib=framework=AudioUnit
  cargo:rustc-link-lib=framework=CoreAudio
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS

  --- stderr

  thread &#x27;main&#x27; (169951) panicked at /nix/build/nix-68945-2173018241/kord-0.6.1-vendor/source-registry-0/proc-macro2-1.0.52/src/fallback.rs:752:9:
  &quot;enum_(unnamed_at_/nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14_4/Platforms/MacOSX_platform/Developer/SDKs/MacOSX14_4_sdk/usr/include/MacTypes_h_388_1)&quot; is not a valid Ident
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
