From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Sat, 13 Sep 2025 09:29:19 +0000
Message-ID: <442505.c3287910613@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3287910613
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ERR_PNPM_ABORTED_REMOVE_MODULES_DIR_NO_TTY` could be related to this update, I'll investigate.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442505`
Commit: `8dcccc9aa4533f0c15bdeda1bf914ffa46c9fdd8`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- folo
- memos
- n8n
- vue-language-server
- zipline

  :white_check_mark: 52 packages built:

- apache-answer
- authelia
- bash-language-server
- bumpp
- equibop
- equicord
- fedistar
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gale
- gitify
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.custom-sidebar
- homepage-dashboard
- homer
- immich
- immich-cli
- legcord
- moonlight
- ni
- openlist
- paperless-ngx
- paperless-ngx.dist
- pnpm (pnpm_10)
- pocket-id
- podman-desktop
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- renovate
- sftool-gui
- signal-desktop
- splayer
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- teleport_18
- teleport_18.client
- typespec
- umami
- vencord
- vencord-web-extension
- vesktop
- webcord-vencord
- youtube-music

---

Error logs: `x86_64-linux`

folo
<pre>../../dist/renderer/assets/wolfram-lXgVvXCa.js                         262.39 kB
../../dist/renderer/assets/katex-DsmCZfJr.js                           265.43 kB
../../dist/renderer/assets/index-BkhWhpMW.js                           269.18 kB
../../dist/renderer/assets/radar-VG2SY3DT-C7T0_FwS.js                  317.35 kB
../../dist/renderer/assets/cytoscape.esm-C9Ik2QeP.js                   438.64 kB
../../dist/renderer/assets/mermaid.core-CrTMWOwd.js                    473.03 kB
../../dist/renderer/assets/cpp-ChttZZSa.js                             626.08 kB
../../dist/renderer/assets/emacs-lisp-C9XAeP06.js                      779.85 kB
../../dist/renderer/assets/physics-BM4kW-A5.js                       1,987.51 kB
../../dist/renderer/assets/AISplineLoader-CKLuXrrt.js                1,992.01 kB
../../dist/renderer/assets/main-D83Gc0mz.js                          4,250.04 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
â built in 1m 36s
âERR_PNPM_ABORTED_REMOVE_MODULES_DIR_NO_TTYâ Aborted removal of modules directory due to no TTY

If you are running pnpm in CI, set the CI environment variable to "true".</pre>

memos
<pre>database/sql.withLock({0x13944b0, 0xc00019c780}, 0xc000027a38)
	/nix/store/3fd683jfggglpshxprz9mi5sz8wd3c9p-go-1.25.0/share/go/src/database/sql/sql.go:3572 +0x71
database/sql.(*Tx).Commit(0xc00019c800)
	/nix/store/3fd683jfggglpshxprz9mi5sz8wd3c9p-go-1.25.0/share/go/src/database/sql/sql.go:2312 +0xea
github.com/usememos/memos/store.(*Store).preMigrate(0xc0001fcaa0, {0x1398268, 0x1c33540})
	/build/source/store/migrator.go:131 +0x2e5
github.com/usememos/memos/store.(*Store).Migrate(0xc0001fcaa0, {0x1398268, 0x1c33540})
	/build/source/store/migrator.go:40 +0x52
github.com/usememos/memos/store/test.NewTestingStore({0x1398268, 0x1c33540}, 0x192c6e0?)
	/build/source/store/test/store.go:31 +0x16c
github.com/usememos/memos/server/router/api/v1/test.NewTestService(0xf?)
	/build/source/server/router/api/v1/test/test_helper.go:26 +0x28
github.com/usememos/memos/server/router/api/v1/test.TestListWebhooks.func1(0xc0004916c0)
	/build/source/server/router/api/v1/test/webhook_service_test.go:123 +0x48
testing.tRunner(0xc0004916c0, 0xc000530228)
	/nix/store/3fd683jfggglpshxprz9mi5sz8wd3c9p-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 474
	/nix/store/3fd683jfggglpshxprz9mi5sz8wd3c9p-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/usememos/memos/server/router/api/v1/test	600.388s
FAIL</pre>

n8n
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing pnpmConfigHook
Using fetcherVersion: 1
Configuring pnpm store
/build /build/source
/build/source
Installing dependencies
/nix/store/zdqqvy8vw2ly7qvm0v9nvwwr2h7v90kh-pnpm-config-hook/nix-support/setup-hook: line 3:    76 Killed                     pnpm install --offline --ignore-scripts "${pnpmInstallFlags[@]}" --frozen-lockfile

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to "" (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the 'got: sha256-' value back into the pnpmDeps.hash field
</pre>

vue-language-server
<pre>node_modules/.pnpm/@lerna-lite+core@4.1.2_@types+node@22.15.2_typescript@5.9.2/node_modules/@lerna-lite/core/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
node_modules/.pnpm/@lerna-lite+core@4.1.2_@types+node@22.15.2_typescript@5.9.2/node_modules/@lerna-lite/core/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
node_modules/.pnpm/@typescript-eslint+tsconfig-utils@8.39.1_typescript@5.9.2/node_modules/@typescript-eslint/tsconfig-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
node_modules/.pnpm/@typescript-eslint+tsconfig-utils@8.39.1_typescript@5.9.2/node_modules/@typescript-eslint/tsconfig-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@8.39.1_eslint@9.27.0_typescript@5.9.2/node_modules/@typescript-eslint/utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@8.39.1_eslint@9.27.0_typescript@5.9.2/node_modules/@typescript-eslint/utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@8.39.1_eslint@9.27.0_typescript@5.9.2/node_modules/@typescript-eslint/utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
Finished pnpmConfigHook
configurePhase completed in 6 minutes 16 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

> @ build /build/source
> tsc -b packages/language-server

Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
âERR_PNPM_ABORTED_REMOVE_MODULES_DIR_NO_TTYâ Aborted removal of modules directory due to no TTY

If you are running pnpm in CI, set the CI environment variable to "true".</pre>
