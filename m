From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: fix multiple-output derivation
Date: Thu, 09 Oct 2025 18:45:15 +0000
Message-ID: <450383.c3387109666@nixpkgs.nixlore.dev>
In-Reply-To: <450383@nixpkgs.nixlore.dev>
References: <450383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450383#issuecomment-3387109666
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450383`
Commit: [`7e8a2ef6bfd1772c8d2aad7ebd267d2430cd4442`](https://github.com/NixOS/nixpkgs/commit/7e8a2ef6bfd1772c8d2aad7ebd267d2430cd4442) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e8a2ef6bfd1772c8d2aad7ebd267d2430cd4442..pull/450383/head))
Merge: [`b57028efb0a00f2f71f567512e22709c81f35952`](https://github.com/NixOS/nixpkgs/commit/b57028efb0a00f2f71f567512e22709c81f35952)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/18385313874

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450383-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/h14c8c9sjd2rbrv8rwpallk8rw4hfizb-wasmtime-37.0.2 \
  /nix/store/14hxq90ax4bg9afswym3265mjr19nxf4-wasmtime-37.0.2-dev \
  /nix/store/ynzq1dbjhkigzzqii7hknd698d6r6gcm-wasmtime-37.0.2-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450383-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/xmv8lwfslal4n8q0dghkdwwvk3pj3cwy-wasmtime-37.0.2 \
  /nix/store/vrmlqmij3dwxvjnlmhaa9qpvl30qds7f-wasmtime-37.0.2-dev \
  /nix/store/0wkm7fpqcxbx461l25hpj1bd4082s5fn-wasmtime-37.0.2-lib
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---

Error logs: `x86_64-darwin`

wasmtime
<pre>   Compiling wasmtime-cli-flags v37.0.2 (/nix/build/nix-11879-2996135974/source/crates/cli-flags)
   Compiling wasmtime-wasi-threads v37.0.2 (/nix/build/nix-11879-2996135974/source/crates/wasi-threads)
   Compiling wasmtime-wasi-tls v37.0.2 (/nix/build/nix-11879-2996135974/source/crates/wasi-tls)
   Compiling clap_complete v4.5.28
   Compiling wasmtime-wasi-config v37.0.2 (/nix/build/nix-11879-2996135974/source/crates/wasi-config)
   Compiling wasmtime-wasi-keyvalue v37.0.2 (/nix/build/nix-11879-2996135974/source/crates/wasi-keyvalue)
   Compiling wasmtime-internal-explorer v37.0.2 (/nix/build/nix-11879-2996135974/source/crates/explorer)
   Compiling wasmtime-internal-c-api-macros v37.0.2 (/nix/build/nix-11879-2996135974/source/crates/c-api-macros)
   Compiling listenfd v1.0.0
   Compiling wasmtime-c-api v37.0.2 (/nix/build/nix-11879-2996135974/source/crates/c-api/artifact)
    Finished `release` profile [optimized] target(s) in 13m 23s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 13 minutes 29 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Moving /nix/store/vzb38a9w601zfwhn5hmlhmpqy35sq6lz-wasmtime-37.0.2/lib to /nix/store/b9dl7wzhj0bb7zc4x0q2bfim8szh81r4-wasmtime-37.0.2-lib/lib
error: install_name_tool: can&#x27;t open file: /nix/store/p1l42irxcqiiw08grr8vp90m6xhap13x-wasmtime-37.0.2-dev/lib/libwasmtime.dylib (No such file or directory)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- wasmtime
- wasmtime.dev
- wasmtime.lib

---

Error logs: `aarch64-darwin`

wasmtime
<pre>   Compiling wasmtime-cli-flags v37.0.2 (/nix/build/nix-6241-2989678971/source/crates/cli-flags)
   Compiling wasmtime-wasi-threads v37.0.2 (/nix/build/nix-6241-2989678971/source/crates/wasi-threads)
   Compiling wasmtime-wasi-tls v37.0.2 (/nix/build/nix-6241-2989678971/source/crates/wasi-tls)
   Compiling clap_complete v4.5.28
   Compiling wasmtime-internal-explorer v37.0.2 (/nix/build/nix-6241-2989678971/source/crates/explorer)
   Compiling wasmtime-wasi-keyvalue v37.0.2 (/nix/build/nix-6241-2989678971/source/crates/wasi-keyvalue)
   Compiling wasmtime-wasi-config v37.0.2 (/nix/build/nix-6241-2989678971/source/crates/wasi-config)
   Compiling wasmtime-internal-c-api-macros v37.0.2 (/nix/build/nix-6241-2989678971/source/crates/c-api-macros)
   Compiling listenfd v1.0.0
   Compiling wasmtime-c-api v37.0.2 (/nix/build/nix-6241-2989678971/source/crates/c-api/artifact)
    Finished `release` profile [optimized] target(s) in 7m 08s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 7 minutes 9 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Moving /nix/store/yilnaqi3156rs2b7m3pjiqg4514z7gfr-wasmtime-37.0.2/lib to /nix/store/sd7g2rpbrzrm413sqj3bg7v81w14fhcg-wasmtime-37.0.2-lib/lib
error: install_name_tool: can&#x27;t open file: /nix/store/sv0r1wia0rydg9ln9igdjhyacvm43rf9-wasmtime-37.0.2-dev/lib/libwasmtime.dylib (No such file or directory)</pre>
