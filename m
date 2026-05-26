From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Tue, 26 May 2026 15:04:33 +0000
Message-ID: <507754.c4545405929@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4545405929
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the latest changes from this PR branch again today and the build check on macOS (`aarch64-darwin`) failed for `.#handy`.

Summary:
- command: `nix build .#handy -L --no-link`
- result: build failure in `pkgs/by-name/ha/handy/package.nix`
- key error: build script panics trying to invoke `swiftc`

Relevant tail:
```text
warning: handy@0.8.3: Apple Intelligence SDK not found. Building with stubs.
error: failed to run custom build command for `handy v0.8.3 (/nix/var/nix/b/617lignynv4rmgq5b6r54r70v8/source/src-tauri)`

Caused by:
  process didn't exit successfully: `/nix/var/nix/b/617lignynv4rmgq5b6r54r70v8/source/src-tauri/target/release/build/handy-b8d092ea7164593c/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=swift/apple_intelligence.swift
  cargo:rerun-if-changed=swift/apple_intelligence_stub.swift
  cargo:rerun-if-changed=swift/apple_intelligence_bridge.h
  cargo:warning=Apple Intelligence SDK not found. Building with stubs.

  --- stderr

  thread 'main' (529833) panicked at build.rs:214:10:
  Failed to invoke swiftc for Apple Intelligence bridge: Os { code: 2, kind: NotFound, message: "No such file or directory" }
```
Full nix build log
```text
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wqhcqngann5vqk7lmq2p4r81ccp7b2vy-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/b/617lignynv4rmgq5b6r54r70v8/source/src-tauri/Cargo.lock and /nix/var/nix/b/617lignynv4rmgq5b6r54r70v8/handy-0.8.3-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing tauriBuildHook
patching script interpreter paths in node_modules
node_modules/.bun/vite@6.4.1+7a8817babe89462e/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/bin/reinstall_msedge_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/bin/reinstall_chrome_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/bin/reinstall_msedge_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/bin/reinstall_msedge_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/bin/reinstall_chrome_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/bin/reinstall_msedge_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/bin/reinstall_chrome_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/bin/reinstall_msedge_dev_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/bin/reinstall_chrome_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/bin/reinstall_msedge_dev_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/lib/utilsBundleImpl/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/sh"
node_modules/.bun/playwright-core@1.58.0/node_modules/playwright-core/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/semver@6.3.1/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/eslint@9.39.1+25f80d91605d4d4a/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/@tauri-apps+cli@2.10.0/node_modules/@tauri-apps/cli/tauri.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/js-yaml@4.1.1/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/loose-envify@1.4.0/node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/acorn@8.15.0/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/json5@2.2.3/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/nanoid@3.3.11/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/resolve@1.22.11/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/eslint@9.39.1+575c53898a930b83/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/update-browserslist-db@1.1.4+bec49e0408f96a44/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/jsesc@3.1.0/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/browserslist@4.27.0+bec49e0408f96a44/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/rollup@4.52.5/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/baseline-browser-mapping@2.8.20/node_modules/baseline-browser-mapping/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/semver@7.7.3/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/@babel+parser@7.28.5/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/jiti@2.6.1/node_modules/jiti/lib/jiti-cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/typescript@5.6.3/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/typescript@5.6.3/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/which@2.0.2/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/playwright@1.58.0/node_modules/playwright/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/prettier@3.6.2/node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/@playwright+test@1.58.0/node_modules/@playwright/test/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
node_modules/.bun/esbuild@0.25.11/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sf85v1qd1glkmsyfxwn9p8wridb4qf6y-nodejs-24.14.1/bin/node"
[0m[2m[35m$[0m [2m[1mtsc && vite build[0m
[36mvite v6.4.1 [32mbuilding for production...[36m[39m
[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[32m✓[39m 1922 modules transformed.
[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2K[1G[2mdist/[22m[32mindex.html                   [39m[1m[2m  0.48 kB[22m[1m[22m[2m │ gzip:   0.30 kB[22m
[2mdist/[22m[32msrc/overlay/index.html       [39m[1m[2m  0.71 kB[22m[1m[22m[2m │ gzip:   0.36 kB[22m
[2mdist/[22m[2massets/[22m[35moverlay-CN1fqQUP.css  [39m[1m[2m  1.25 kB[22m[1m[22m[2m │ gzip:   0.58 kB[22m
[2mdist/[22m[2massets/[22m[35mmain-W6uwlNqG.css     [39m[1m[2m 41.82 kB[22m[1m[22m[2m │ gzip:   7.79 kB[22m
[2mdist/[22m[2massets/[22m[36moverlay-Buj75tE1.js   [39m[1m[2m 10.01 kB[22m[1m[22m[2m │ gzip:   4.12 kB[22m
[2mdist/[22m[2massets/[22m[36mmain-cI7zHubA.js      [39m[1m[2m330.39 kB[22m[1m[22m[2m │ gzip: 105.12 kB[22m
[2mdist/[22m[2massets/[22m[36mindex-CSKIFrl2.js     [39m[1m[33m663.59 kB[39m[22m[2m │ gzip: 182.98 kB[22m
[33m
(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.[39m
[32m✓ built in 972ms[39m
cargo-tauri.hook cargoFlags: -j 14 --target aarch64-apple-darwin --offline --profile release
cargo-tauri.hook tauriFlags: --bundles app --target aarch64-apple-darwin
[1m[32m        Info[0m Looking up installed tauri packages to check mismatched versions...
[1m[92m   Compiling[0m unicode-ident v1.0.24
[1m[92m   Compiling[0m proc-macro2 v1.0.106
[1m[92m   Compiling[0m quote v1.0.44
[1m[92m   Compiling[0m libc v0.2.182
[1m[92m   Compiling[0m cfg-if v1.0.4
[1m[92m   Compiling[0m serde_core v1.0.228
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m find-msvc-tools v0.1.9
[1m[92m   Compiling[0m autocfg v1.5.0
[1m[92m   Compiling[0m zerocopy v0.8.39
[1m[92m   Compiling[0m memchr v2.8.0
[1m[92m   Compiling[0m zmij v1.0.21
[1m[92m   Compiling[0m itoa v1.0.17
[1m[92m   Compiling[0m getrandom v0.4.1
[1m[92m   Compiling[0m cc v1.2.56
[1m[92m   Compiling[0m serde v1.0.228
[1m[92m   Compiling[0m log v0.4.29
[1m[92m   Compiling[0m icu_properties_data v2.1.2
[1m[92m   Compiling[0m strsim v0.11.1
[1m[92m   Compiling[0m icu_normalizer_data v2.1.1
[1m[92m   Compiling[0m siphasher v1.0.2
[1m[92m   Compiling[0m phf_shared v0.11.3
[1m[92m   Compiling[0m stable_deref_trait v1.2.1
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m thiserror v2.0.18
[1m[92m   Compiling[0m ident_case v1.0.1
[1m[92m   Compiling[0m byteorder v1.5.0
[1m[92m   Compiling[0m serde_json v1.0.149
[1m[92m   Compiling[0m smallvec v1.15.1
[1m[92m   Compiling[0m siphasher v0.3.11
[1m[92m   Compiling[0m thiserror v1.0.69
[1m[92m   Compiling[0m getrandom v0.1.16
[1m[92m   Compiling[0m anyhow v1.0.102
[1m[92m   Compiling[0m typeid v1.0.3
[1m[92m   Compiling[0m percent-encoding v2.3.2
[1m[92m   Compiling[0m glob v0.3.3
[1m[92m   Compiling[0m utf-8 v0.7.6
[1m[92m   Compiling[0m syn v1.0.109
[1m[92m   Compiling[0m aho-corasick v1.1.4
[1m[92m   Compiling[0m regex-syntax v0.8.9
[1m[92m   Compiling[0m litemap v0.8.1
[1m[92m   Compiling[0m winnow v0.7.14
[1m[92m   Compiling[0m syn v2.0.117
[1m[92m   Compiling[0m writeable v0.6.2
[1m[92m   Compiling[0m regex-automata v0.4.14
[1m[92m   Compiling[0m erased-serde v0.4.9
[1m[92m   Compiling[0m getrandom v0.2.17
[1m[92m   Compiling[0m rand_core v0.6.4
[1m[92m   Compiling[0m bytes v1.11.1
[1m[92m   Compiling[0m toml_parser v1.0.9+spec-1.1.0
[1m[92m   Compiling[0m objc2-exception-helper v0.1.1
[1m[92m   Compiling[0m toml_writer v1.0.6+spec-1.1.0
[1m[92m   Compiling[0m ppv-lite86 v0.2.21
[1m[92m   Compiling[0m phf_shared v0.8.0
[1m[92m   Compiling[0m semver v1.0.27
[1m[92m   Compiling[0m rand_chacha v0.3.1
[1m[92m   Compiling[0m toml_datetime v0.7.5+spec-1.1.0
[1m[92m   Compiling[0m serde_spanned v1.0.4
[1m[92m   Compiling[0m http v1.4.0
[1m[92m   Compiling[0m rand v0.8.5
[1m[92m   Compiling[0m proc-macro-hack v0.5.20+deprecated
[1m[92m   Compiling[0m toml v0.9.12+spec-1.1.0
[1m[92m   Compiling[0m parking_lot_core v0.9.12
[1m[92m   Compiling[0m equivalent v1.0.2
[1m[92m   Compiling[0m rand_core v0.5.1
[1m[92m   Compiling[0m hashbrown v0.16.1
[1m[92m   Compiling[0m regex v1.12.3
[1m[92m   Compiling[0m phf_generator v0.11.3
[1m[92m   Compiling[0m rand_pcg v0.2.1
[1m[92m   Compiling[0m phf_codegen v0.11.3
[1m[92m   Compiling[0m rand_chacha v0.2.2
[1m[92m   Compiling[0m rand v0.7.3
[1m[92m   Compiling[0m phf_shared v0.10.0
[1m[92m   Compiling[0m indexmap v2.13.0
[1m[92m   Compiling[0m objc2 v0.6.3
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m bitflags v2.11.0
[1m[92m   Compiling[0m new_debug_unreachable v1.0.6
[1m[92m   Compiling[0m lock_api v0.4.14
[1m[92m   Compiling[0m phf_generator v0.10.0
[1m[92m   Compiling[0m string_cache_codegen v0.5.4
[1m[92m   Compiling[0m objc2-encode v4.1.0
[1m[92m   Compiling[0m mac v0.1.1
[1m[92m   Compiling[0m synstructure v0.13.2
[1m[92m   Compiling[0m darling_core v0.21.3
[1m[92m   Compiling[0m precomputed-hash v0.1.1
[1m[92m   Compiling[0m phf_generator v0.8.0
[1m[92m   Compiling[0m markup5ever v0.14.1
[1m[92m   Compiling[0m parking_lot v0.12.5
[1m[92m   Compiling[0m phf_codegen v0.8.0
[1m[92m   Compiling[0m futf v0.1.5
[1m[92m   Compiling[0m dtoa v1.0.11
[1m[92m   Compiling[0m base64 v0.22.1
[1m[92m   Compiling[0m num-conv v0.2.0
[1m[92m   Compiling[0m bitflags v1.3.2
[1m[92m   Compiling[0m utf8_iter v1.0.4
[1m[92m   Compiling[0m time-core v0.1.8
[1m[92m   Compiling[0m dtoa-short v0.3.5
[1m[92m   Compiling[0m tendril v0.4.3
[1m[92m   Compiling[0m selectors v0.24.0
[1m[92m   Compiling[0m uuid v1.21.0
[1m[92m   Compiling[0m form_urlencoded v1.2.2
[1m[92m   Compiling[0m indexmap v1.9.3
[1m[92m   Compiling[0m camino v1.2.2
[1m[92m   Compiling[0m nodrop v0.1.14
[1m[92m   Compiling[0m convert_case v0.4.0
[1m[92m   Compiling[0m alloc-no-stdlib v2.0.4
[1m[92m   Compiling[0m unic-char-range v0.9.0
[1m[92m   Compiling[0m unic-common v0.9.0
[1m[92m   Compiling[0m matches v0.1.10
[1m[92m   Compiling[0m alloc-stdlib v0.2.2
[1m[92m   Compiling[0m unic-char-property v0.9.0
[1m[92m   Compiling[0m unic-ucd-version v0.9.0
[1m[92m   Compiling[0m servo_arc v0.2.0
[1m[92m   Compiling[0m serde_derive_internals v0.29.1
[1m[92m   Compiling[0m phf v0.8.0
[1m[92m   Compiling[0m fxhash v0.2.1
[1m[92m   Compiling[0m schemars v0.8.22
[1m[92m   Compiling[0m hashbrown v0.12.3
[1m[92m   Compiling[0m unic-ucd-ident v0.9.0
[1m[92m   Compiling[0m block2 v0.6.2
[1m[92m   Compiling[0m serde_derive v1.0.228
[1m[92m   Compiling[0m zerofrom-derive v0.1.6
[1m[92m   Compiling[0m yoke-derive v0.8.1
[1m[92m   Compiling[0m zerovec-derive v0.11.2
[1m[92m   Compiling[0m displaydoc v0.2.5
[1m[92m   Compiling[0m thiserror-impl v2.0.18
[1m[92m   Compiling[0m thiserror-impl v1.0.69
[1m[92m   Compiling[0m phf_macros v0.11.3
[1m[92m   Compiling[0m cssparser-macros v0.6.1
[1m[92m   Compiling[0m ctor v0.2.9
[1m[92m   Compiling[0m match_token v0.1.0
[1m[92m   Compiling[0m derive_more v0.99.20
[1m[92m   Compiling[0m darling_macro v0.21.3
[1m[92m   Compiling[0m schemars_derive v0.8.22
[1m[92m   Compiling[0m phf v0.11.3
[1m[92m   Compiling[0m brotli-decompressor v5.0.0
[1m[92m   Compiling[0m cfb v0.7.3
[1m[92m   Compiling[0m zerofrom v0.1.6
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m dunce v1.0.5
[1m[92m   Compiling[0m base64 v0.21.7
[1m[92m   Compiling[0m dyn-clone v1.0.20
[1m[92m   Compiling[0m darling v0.21.3
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m serde-untagged v0.1.9
[1m[92m   Compiling[0m dispatch2 v0.3.0
[1m[92m   Compiling[0m yoke v0.8.1
[1m[92m   Compiling[0m powerfmt v0.2.0
[1m[92m   Compiling[0m cssparser v0.29.6
[1m[92m   Compiling[0m phf_macros v0.10.0
[1m[92m   Compiling[0m value-bag v1.12.0
[1m[92m   Compiling[0m serde_with_macros v3.16.1
[1m[92m   Compiling[0m infer v0.19.0
[1m[92m   Compiling[0m brotli v8.0.2
[1m[92m   Compiling[0m objc2-core-foundation v0.3.2
[1m[92m   Compiling[0m deranged v0.5.7
[1m[92m   Compiling[0m quick-xml v0.38.4
[1m[92m   Compiling[0m core-foundation-sys v0.8.7
[1m[92m   Compiling[0m once_cell v1.21.3
[1m[92m   Compiling[0m heck v0.5.0
[1m[92m   Compiling[0m zerovec v0.11.5
[1m[92m   Compiling[0m zerotrie v0.2.3
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m serde_with v3.16.1
[1m[92m   Compiling[0m time v0.3.47
[1m[92m   Compiling[0m version_check v0.9.5
[1m[92m   Compiling[0m tinystr v0.8.2
[1m[92m   Compiling[0m potential_utf v0.1.4
[1m[92m   Compiling[0m phf v0.10.1
[1m[92m   Compiling[0m rustc_version v0.4.1
[1m[92m   Compiling[0m icu_collections v2.1.1
[1m[92m   Compiling[0m icu_locale_core v2.1.1
[1m[92m   Compiling[0m option-ext v0.2.0
[1m[92m   Compiling[0m pin-project-lite v0.2.16
[1m[92m   Compiling[0m string_cache v0.8.9
[1m[92m   Compiling[0m swift-rs v1.0.7
[1m[92m   Compiling[0m cargo-platform v0.1.9
[1m[92m   Compiling[0m jsonptr v0.6.3
[1m[92m   Compiling[0m objc2-foundation v0.3.2
[1m[92m   Compiling[0m dirs-sys v0.5.0
[1m[92m   Compiling[0m embed-resource v3.0.6
[1m[92m   Compiling[0m icu_provider v2.1.1
[1m[92m   Compiling[0m json-patch v3.0.1
[1m[92m   Compiling[0m cargo_metadata v0.19.2
[1m[92m   Compiling[0m plist v1.8.0
[1m[92m   Compiling[0m tauri-winres v0.3.5
[1m[92m   Compiling[0m icu_properties v2.1.2
[1m[92m   Compiling[0m icu_normalizer v2.1.1
[1m[92m   Compiling[0m dirs v6.0.0
[1m[92m   Compiling[0m cargo_toml v0.22.3
[1m[92m   Compiling[0m crc32fast v1.5.0
[1m[92m   Compiling[0m html5ever v0.29.1
[1m[92m   Compiling[0m objc2-core-text v0.3.2
[1m[92m   Compiling[0m objc2-core-video v0.3.2
[1m[92m   Compiling[0m lazy_static v1.5.0
[1m[92m   Compiling[0m typenum v1.19.0
[1m[92m   Compiling[0m bytemuck v1.25.0
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m idna_adapter v1.2.1
[1m[92m   Compiling[0m idna v1.1.0
[1m[92m   Compiling[0m core-foundation v0.10.1
[1m[92m   Compiling[0m tokio-macros v2.6.0
[1m[92m   Compiling[0m socket2 v0.6.2
[1m[92m   Compiling[0m mio v1.1.1
[1m[92m   Compiling[0m url v2.5.8
[1m[92m   Compiling[0m kuchikiki v0.8.8-speedreader
[1m[92m   Compiling[0m simd-adler32 v0.3.8
[1m[92m   Compiling[0m tokio v1.49.0
[1m[92m   Compiling[0m adler2 v2.0.1
[1m[92m   Compiling[0m urlpattern v0.3.0
[1m[92m   Compiling[0m miniz_oxide v0.8.9
[1m[92m   Compiling[0m crossbeam-utils v0.8.21
[1m[92m   Compiling[0m flate2 v1.1.9
[1m[92m   Compiling[0m tauri-utils v2.8.2 (https://github.com/cjpais/tauri.git?branch=handy-2.10.2#ad9ba944)
[1m[92m   Compiling[0m fdeflate v0.3.7
[1m[92m   Compiling[0m dpi v0.1.2
[1m[92m   Compiling[0m foreign-types-macros v0.2.3
[1m[92m   Compiling[0m time-macros v0.2.27
[1m[92m   Compiling[0m num_threads v0.1.7
[1m[92m   Compiling[0m foreign-types-shared v0.3.1
[1m[92m   Compiling[0m raw-window-handle v0.6.2
[1m[92m   Compiling[0m foreign-types v0.5.0
[1m[92m   Compiling[0m crossbeam-channel v0.5.15
[1m[92m   Compiling[0m core-graphics-types v0.2.0
[1m[92m   Compiling[0m cookie v0.18.1
[1m[92m   Compiling[0m zerocopy-derive v0.8.39
[1m[92m   Compiling[0m paste v1.0.15
[1m[92m   Compiling[0m crypto-common v0.1.7
[1m[92m   Compiling[0m block-buffer v0.10.4
[1m[92m   Compiling[0m objc2-security v0.3.2
[1m[92m   Compiling[0m fax_derive v0.2.0
[1m[92m   Compiling[0m objc2-javascript-core v0.3.2
[1m[92m   Compiling[0m zune-core v0.4.12
[1m[92m   Compiling[0m Inflector v0.11.4
[1m[92m   Compiling[0m unicode-segmentation v1.12.0
[1m[92m   Compiling[0m zune-jpeg v0.4.21
[1m[92m   Compiling[0m fax v0.2.6
[1m[92m   Compiling[0m specta-macros v2.0.0-rc.18
[1m[92m   Compiling[0m keyboard-types v0.7.0
[1m[92m   Compiling[0m png v0.17.16
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m tauri-plugin v2.5.3
[1m[92m   Compiling[0m tauri-build v2.5.5
[1m[92m   Compiling[0m pxfm v0.1.27
[1m[92m   Compiling[0m objc2-metal v0.3.2
[1m[92m   Compiling[0m objc2-core-image v0.3.2
[1m[92m   Compiling[0m objc2-cloud-kit v0.3.2
[1m[92m   Compiling[0m objc2-quartz-core v0.3.2
[1m[92m   Compiling[0m objc2-core-data v0.3.2
[1m[92m   Compiling[0m objc2-core-graphics v0.3.2
[1m[92m   Compiling[0m half v2.7.1
[1m[92m   Compiling[0m cpufeatures v0.2.17
[1m[92m   Compiling[0m tauri-runtime v2.10.0 (https://github.com/cjpais/tauri.git?branch=handy-2.10.2#ad9ba944)
[1m[92m   Compiling[0m quick-error v2.0.1
[1m[92m   Compiling[0m dispatch v0.2.0
[1m[92m   Compiling[0m weezl v0.1.12
[1m[92m   Compiling[0m wry v0.54.2
[1m[92m   Compiling[0m sha2 v0.10.9
[1m[92m   Compiling[0m specta v2.0.0-rc.22
[1m[92m   Compiling[0m tiff v0.10.3
[1m[92m   Compiling[0m ico v0.5.0
[1m[92m   Compiling[0m objc2-app-kit v0.3.2
[1m[92m   Compiling[0m moxcms v0.7.11
[1m[92m   Compiling[0m core-graphics v0.24.0
[1m[92m   Compiling[0m png v0.18.1
[1m[92m   Compiling[0m byteorder-lite v0.1.0
[1m[92m   Compiling[0m getrandom v0.3.4
[1m[92m   Compiling[0m tauri-runtime-wry v2.10.0 (https://github.com/cjpais/tauri.git?branch=handy-2.10.2#ad9ba944)
[1m[92m   Compiling[0m tauri-codegen v2.5.4
[1m[92m   Compiling[0m serialize-to-javascript-impl v0.1.2
[1m[92m   Compiling[0m mime v0.3.17
[1m[92m   Compiling[0m serialize-to-javascript v0.1.2
[1m[92m   Compiling[0m serde_repr v0.1.20
[1m[92m   Compiling[0m http-range v0.1.5
[1m[92m   Compiling[0m arrayvec v0.7.6
[1m[92m   Compiling[0m embed_plist v1.2.2
[1m[92m   Compiling[0m futures-core v0.3.32
[1m[92m   Compiling[0m rustix v1.1.3
[1m[92m   Compiling[0m tracing-core v0.1.36
[1m[92m   Compiling[0m core-foundation v0.9.4
[1m[92m   Compiling[0m tracing-attributes v0.1.31
[1m[92m   Compiling[0m errno v0.3.14
[1m[92m   Compiling[0m fastrand v2.3.0
[1m[92m   Compiling[0m rustversion v1.0.22
[1m[92m   Compiling[0m symphonia-core v0.5.5
[1m[92m   Compiling[0m num-integer v0.1.46
[1m[92m   Compiling[0m tauri v2.10.2
[1m[92m   Compiling[0m tauri-macros v2.5.4
[1m[92m   Compiling[0m wasm-bindgen-shared v0.2.110
[1m[92m   Compiling[0m encoding_rs v0.8.35
[1m[92m   Compiling[0m tracing v0.1.44
[1m[92m   Compiling[0m slab v0.4.12
[1m[92m   Compiling[0m image v0.25.9
[1m[92m   Compiling[0m tempfile v3.25.0
[1m[92m   Compiling[0m clang-sys v1.8.1
[1m[92m   Compiling[0m ring v0.17.14
[1m[92m   Compiling[0m httparse v1.10.1
[1m[92m   Compiling[0m zeroize v1.8.2
[1m[92m   Compiling[0m prettyplease v0.2.37
[1m[92m   Compiling[0m security-framework-sys v2.17.0
[1m[92m   Compiling[0m symphonia-metadata v0.5.5
[1m[92m   Compiling[0m http-body v1.0.1
[1m[92m   Compiling[0m futures-macro v0.3.32
[1m[92m   Compiling[0m base64ct v1.8.3
[1m[92m   Compiling[0m system-configuration-sys v0.6.0
[1m[92m   Compiling[0m minimal-lexical v0.2.1
[1m[92m   Compiling[0m bumpalo v3.20.2
[1m[92m   Compiling[0m futures-task v0.3.32
[1m[92m   Compiling[0m futures-sink v0.3.32
[1m[92m   Compiling[0m fst v0.4.7
[1m[92m   Compiling[0m native-tls v0.2.18
[1m[92m   Compiling[0m tokio-util v0.7.18
[1m[92m   Compiling[0m rustls-pki-types v1.14.0
[1m[92m   Compiling[0m wasm-bindgen-macro-support v0.2.110
[1m[92m   Compiling[0m futures-util v0.3.32
[1m[92m   Compiling[0m nom v7.1.3
[1m[92m   Compiling[0m pem-rfc7468 v0.7.0
[1m[92m   Compiling[0m security-framework v3.7.0
[1m[92m   Compiling[0m wasm-bindgen v0.2.110
[1m[92m   Compiling[0m libloading v0.8.9
[1m[92m   Compiling[0m untrusted v0.9.0
[1m[92m   Compiling[0m try-lock v0.2.5
[1m[92m   Compiling[0m atomic-waker v1.1.2
[1m[92m   Compiling[0m tower-service v0.3.3
[1m[92m   Compiling[0m bindgen v0.72.1
[1m[92m   Compiling[0m either v1.15.0
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m virtue v0.0.18
[1m[92m   Compiling[0m itertools v0.12.1
[1m[92m   Compiling[0m cexpr v0.6.0
[1m[92m   Compiling[0m anstyle-parse v0.2.7
[1m[92m   Compiling[0m bincode_derive v2.0.1
[1m[92m   Compiling[0m h2 v0.4.13
[1m[92m   Compiling[0m want v0.3.1
[1m[92m   Compiling[0m webpki-root-certs v1.0.6
[1m[92m   Compiling[0m ureq-proto v0.5.3
[1m[92m   Compiling[0m der v0.7.10
[1m[92m   Compiling[0m futures-channel v0.3.32
[1m[92m   Compiling[0m num-complex v0.4.6
[1m[92m   Compiling[0m socks v0.3.4
[1m[92m   Compiling[0m rustc-hash v2.1.1
[1m[92m   Compiling[0m wasm-bindgen-macro v0.2.110
[1m[92m   Compiling[0m anstyle v1.0.14
[1m[92m   Compiling[0m rustls v0.23.36
[1m[92m   Compiling[0m colorchoice v1.0.5
[1m[92m   Compiling[0m anstyle-query v1.1.5
[1m[92m   Compiling[0m is_terminal_polyfill v1.70.2
[1m[92m   Compiling[0m libm v0.2.16
[1m[92m   Compiling[0m pin-utils v0.1.0
[1m[92m   Compiling[0m anstream v0.6.21
[1m[92m   Compiling[0m ureq v3.2.0
[1m[92m   Compiling[0m system-configuration v0.7.0
[1m[92m   Compiling[0m symphonia-utils-xiph v0.5.5
[1m[92m   Compiling[0m darling_core v0.20.11
[1m[92m   Compiling[0m cmake v0.1.57
[1m[92m   Compiling[0m matrixmultiply v0.3.10
[1m[92m   Compiling[0m hyper v1.8.1
[1m[92m   Compiling[0m clap_lex v1.1.0
[1m[92m   Compiling[0m subtle v2.6.1
[1m[92m   Compiling[0m fs_extra v1.3.0
[1m[92m   Compiling[0m lzma-rust2 v0.15.7
[1m[92m   Compiling[0m hmac-sha256 v1.1.14
[1m[92m   Compiling[0m ipnet v2.11.0
[1m[92m   Compiling[0m clap_builder v4.5.60
[1m[92m   Compiling[0m ort-sys v2.0.0-rc.12
[1m[92m   Compiling[0m hyper-util v0.1.20
[1m[92m   Compiling[0m darling_macro v0.20.11
[1m[92m   Compiling[0m js-sys v0.3.87
[1m[92m   Compiling[0m tauri-plugin-fs v2.4.5
[1m[92m   Compiling[0m sync_wrapper v1.0.2
[1m[92m   Compiling[0m objc2-core-audio-types v0.3.2
[1m[92m   Compiling[0m unty v0.0.4
[1m[92m   Compiling[0m pkg-config v0.3.32
[1m[92m   Compiling[0m cbindgen v0.29.2
[1m[92m   Compiling[0m tower-layer v0.3.3
[1m[92m   Compiling[0m strength_reduce v0.2.4
[1m[92m   Compiling[0m vcpkg v0.2.15
[1m[92m   Compiling[0m rawpointer v0.2.1
[1m[92m   Compiling[0m cfg_aliases v0.2.1
[1m[92m   Compiling[0m transpose v0.2.3
[1m[92m   Compiling[0m tower v0.5.3
[1m[92m   Compiling[0m nix v0.30.1
[1m[92m   Compiling[0m whisper-rs-sys v0.15.0
[1m[92m   Compiling[0m rustls-webpki v0.103.9
[1m[92m   Compiling[0m libsqlite3-sys v0.35.0
[1m[92m   Compiling[0m objc2-core-audio v0.3.2
[1m[92m   Compiling[0m bincode v2.0.1
[1m[92m   Compiling[0m clap v4.5.60
[1m[92m   Compiling[0m darling v0.20.11
[1m[92m   Compiling[0m http-body-util v0.1.3
[1m[92m   Compiling[0m primal-check v0.3.4
[1m[92m   Compiling[0m core-graphics-types v0.1.3
[1m[92m   Compiling[0m async-trait v0.1.89
[1m[92m   Compiling[0m wasm-bindgen-test-macro v0.3.60
[1m[92m   Compiling[0m malloc_buf v0.0.6
[1m[92m   Compiling[0m oorandom v11.1.5
[1m[92m   Compiling[0m iri-string v0.7.10
[1m[92m   Compiling[0m wasm-bindgen-test-shared v0.2.110
[1m[92m   Compiling[0m foldhash v0.1.5
[1m[92m   Compiling[0m rust_decimal v1.40.0
[1m[92m   Compiling[0m nu-ansi-term v0.50.3
[1m[92m   Compiling[0m foreign-types-shared v0.1.1
[1m[92m   Compiling[0m cast v0.3.0
[1m[92m   Compiling[0m foreign-types v0.3.2
[1m[92m   Compiling[0m hashbrown v0.15.5
[1m[92m   Compiling[0m wasm-bindgen-futures v0.4.60
[1m[92m   Compiling[0m objc v0.2.7
[1m[92m   Compiling[0m wasm-bindgen-test v0.3.60
[1m[92m   Compiling[0m derive_builder_core v0.20.2
[1m[92m   Compiling[0m ferrous-opencc-compiler v0.1.0
[1m[92m   Compiling[0m rustfft v6.4.1
[1m[92m   Compiling[0m tower-http v0.6.8
[1m[92m   Compiling[0m objc2-audio-toolbox v0.3.2
[1m[92m   Compiling[0m ndarray v0.17.2
[1m[92m   Compiling[0m objc2-web-kit v0.3.2
[1m[92m   Compiling[0m muda v0.17.1
[1m[92m   Compiling[0m tao v0.34.5
[1m[92m   Compiling[0m window-vibrancy v0.6.0
[1m[92m   Compiling[0m tokio-rustls v0.26.4
[1m[92m   Compiling[0m tray-icon v0.21.3
[1m[92m   Compiling[0m tauri-plugin-store v2.4.2
[1m[92m   Compiling[0m tauri-plugin-global-shortcut v2.3.1
[1m[92m   Compiling[0m tauri-plugin-autostart v2.5.1
[1m[92m   Compiling[0m tauri-plugin-process v2.3.1
[1m[92m   Compiling[0m tauri-plugin-opener v2.5.3
[1m[92m   Compiling[0m tauri-plugin-updater v2.10.0
[1m[92m   Compiling[0m tauri-plugin-log v2.8.0
[1m[92m   Compiling[0m tauri-plugin-macos-permissions v2.3.0
[1m[92m   Compiling[0m tauri-plugin-dialog v2.6.0
[1m[92m   Compiling[0m tauri-plugin-clipboard-manager v2.3.2
[1m[92m   Compiling[0m tauri-plugin-os v2.3.2
[1m[92m   Compiling[0m dirs-sys v0.3.7
[1m[92m   Compiling[0m cpal v0.16.0
[1m[92m   Compiling[0m block v0.1.6
[1m[92m   Compiling[0m eyre v0.6.12
[1m[92m   Compiling[0m macos-accessibility-client v0.0.1
[1m[92m   Compiling[0m rfd v0.16.0
[1m[92m   Compiling[0m whisper-rs v0.16.0
[1m[92m   Compiling[0m extended v0.1.0
[1m[92m   Compiling[0m symphonia-format-riff v0.5.5
[1m[92m   Compiling[0m cocoa-foundation v0.1.2
[1m[92m   Compiling[0m dirs v4.0.0
[1m[92m   Compiling[0m ort v2.0.0-rc.12
[1m[92m   Compiling[0m ferrous-opencc v0.2.3
[1m[92m   Compiling[0m hyper-rustls v0.27.7
[1m[92m   Compiling[0m rustls-platform-verifier v0.6.2
[1m[92m   Compiling[0m tokio-native-tls v0.3.1
[1m[92m   Compiling[0m coreaudio-rs v0.13.0
[1m[92m   Compiling[0m objc2-osa-kit v0.3.2
[1m[92m   Compiling[0m derive_builder_macro v0.20.2
[1m[92m   Compiling[0m hashlink v0.10.0
[1m[92m   Compiling[0m core-graphics v0.22.3
[1m[92m   Compiling[0m symphonia-format-isomp4 v0.5.5
[1m[92m   Compiling[0m symphonia-format-ogg v0.5.5
[1m[92m   Compiling[0m symphonia-bundle-flac v0.5.5
[1m[92m   Compiling[0m symphonia-codec-vorbis v0.5.5
[1m[92m   Compiling[0m symphonia-bundle-mp3 v0.5.5
[1m[92m   Compiling[0m xattr v1.6.1
[1m[92m   Compiling[0m symphonia-codec-aac v0.5.5
[1m[92m   Compiling[0m symphonia-codec-pcm v0.5.5
[1m[92m   Compiling[0m num-bigint v0.4.6
[1m[92m   Compiling[0m specta-serde v0.0.9
[1m[92m   Compiling[0m clap_derive v4.5.55
[1m[92m   Compiling[0m enum-map-derive v0.17.0
[1m[92m   Compiling[0m filetime v0.2.27
[1m[92m   Compiling[0m mach2 v0.4.3
[1m[92m   Compiling[0m is-terminal v0.4.17
[1m[92m   Compiling[0m pathdiff v0.2.3
[1m[92m   Compiling[0m ryu v1.0.23
[1m[92m   Compiling[0m dasp_sample v0.11.0
[1m[92m   Compiling[0m heck v0.4.1
[1m[92m   Compiling[0m termcolor v1.4.1
[1m[92m   Compiling[0m signal-hook v0.3.18
[1m[92m   Compiling[0m humantime v2.3.0
[1m[92m   Compiling[0m fallible-iterator v0.3.0
[1m[92m   Compiling[0m fallible-streaming-iterator v0.1.9
[1m[92m   Compiling[0m indenter v0.3.4
[1m[92m   Compiling[0m utf8-width v0.1.8
[1m[92m   Compiling[0m transcribe-rs v0.3.8
[1m[92m   Compiling[0m rusqlite_migration v2.3.0
[1m[92m   Compiling[0m byte-unit v5.2.0
[1m[92m   Compiling[0m env_logger v0.10.2
[1m[92m   Compiling[0m strum_macros v0.24.3
[1m[92m   Compiling[0m serde_urlencoded v0.7.1
[1m[92m   Compiling[0m open v5.3.3
[1m[92m   Compiling[0m enum-map v2.7.3
[1m[92m   Compiling[0m num-rational v0.4.2
[1m[92m   Compiling[0m tar v0.4.44
[1m[92m   Compiling[0m specta-typescript v0.0.9
[1m[92m   Compiling[0m symphonia v0.5.5
[1m[92m   Compiling[0m cocoa v0.24.1
[1m[92m   Compiling[0m derive_builder v0.20.2
[1m[92m   Compiling[0m os_info v3.14.0
[1m[92m   Compiling[0m osakit v0.3.1
[1m[92m   Compiling[0m hyper-tls v0.6.0
[1m[92m   Compiling[0m reqwest v0.13.2
[1m[92m   Compiling[0m auto-launch v0.5.0
[1m[92m   Compiling[0m realfft v3.5.0
[1m[92m   Compiling[0m global-hotkey v0.7.0
[1m[92m   Compiling[0m arboard v3.6.1
[1m[92m   Compiling[0m gethostname v1.1.0
[1m[92m   Compiling[0m handy v0.8.3 (/nix/var/nix/b/617lignynv4rmgq5b6r54r70v8/source/src-tauri)
[1m[92m   Compiling[0m signal-hook-registry v1.4.8
[1m[92m   Compiling[0m core-graphics v0.25.0
[1m[92m   Compiling[0m rust-stemmers v1.2.0
[1m[92m   Compiling[0m tauri-specta-macros v2.0.0-rc.16
[1m[92m   Compiling[0m iana-time-zone v0.1.65
[1m[92m   Compiling[0m fern v0.7.1
[1m[92m   Compiling[0m minisign-verify v0.2.4
[1m[92m   Compiling[0m ringbuffer v0.15.0
[1m[92m   Compiling[0m pastey v0.1.1
[1m[92m   Compiling[0m sys-locale v0.3.2
[1m[92m   Compiling[0m strum v0.24.1
[1m[92m   Compiling[0m widestring v1.2.1
[1m[92m   Compiling[0m hound v3.5.1
[1m[92m   Compiling[0m tauri-nspanel v2.1.0 (https://github.com/ahkohd/tauri-nspanel?branch=v2.1#da9c9a8d)
[1m[92m   Compiling[0m vad-rs v0.1.6 (https://github.com/cjpais/vad-rs#2a412ed8)
[1m[92m   Compiling[0m natural v0.5.0
[1m[92m   Compiling[0m tauri-specta v2.0.0-rc.21
[1m[92m   Compiling[0m rdev v0.5.0-2 (https://github.com/rustdesk-org/rdev#a90dbe11)
[1m[92m   Compiling[0m chrono v0.4.43
[1m[33mwarning[0m: handy@0.8.3: Apple Intelligence SDK not found. Building with stubs.
[1m[91merror[0m: failed to run custom build command for `handy v0.8.3 (/nix/var/nix/b/617lignynv4rmgq5b6r54r70v8/source/src-tauri)`

Caused by:
  process didn't exit successfully: `/nix/var/nix/b/617lignynv4rmgq5b6r54r70v8/source/src-tauri/target/release/build/handy-b8d092ea7164593c/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=swift/apple_intelligence.swift
  cargo:rerun-if-changed=swift/apple_intelligence_stub.swift
  cargo:rerun-if-changed=swift/apple_intelligence_bridge.h
  cargo:warning=Apple Intelligence SDK not found. Building with stubs.

  --- stderr

  thread 'main' (529833) panicked at build.rs:214:10:
  Failed to invoke swiftc for Apple Intelligence bridge: Os { code: 2, kind: NotFound, message: "No such file or directory" }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
[1m[33mwarning[0m: build failed, waiting for other jobs to finish...
[1m[31m       Error[0m failed to build app: failed to build app

```
