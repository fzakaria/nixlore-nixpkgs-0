From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo_tauri_1: use libsoup_3, webkitgtk_4_1
Date: Thu, 21 Aug 2025 21:57:12 +0000
Message-ID: <435516.r3142395183@nixpkgs.nixlore.dev>
In-Reply-To: <435516@nixpkgs.nixlore.dev>
References: <435516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435516#pullrequestreview-3142395183
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This won't work

Any app where webkitgtk_4_1 is actually used will error out at build time, since the 4.0 ABI is a hard requirement of Tauri v1. Here's en-croissant for example

Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w4pgp15rr0ijr1gcs6iaj30mcv6sf1mr-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/src-tauri/Cargo.lock and /build/en-croissant-0.11.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing pnpmConfigHook
Using fetcherVersion: 1
Configuring pnpm store
/build /build/source
/build/source
Installing dependencies
Lockfile is up to date, resolution step is skipped
Progress: resolved 1, reused 0, downloaded 0, added 0
Packages: +645

Progress: resolved 1, reused 0, downloaded 0, added 0
Progress: resolved 645, reused 90, downloaded 0, added 0
Progress: resolved 645, reused 178, downloaded 0, added 0
Progress: resolved 645, reused 356, downloaded 0, added 0
Progress: resolved 645, reused 533, downloaded 0, added 0
Progress: resolved 645, reused 643, downloaded 0, added 93
Progress: resolved 645, reused 643, downloaded 0, added 286
Progress: resolved 645, reused 643, downloaded 0, added 520
Progress: resolved 645, reused 644, downloaded 0, added 640
Progress: resolved 645, reused 645, downloaded 0, added 643
Progress: resolved 645, reused 645, downloaded 0, added 644
Progress: resolved 645, reused 645, downloaded 0, added 645
Progress: resolved 645, reused 645, downloaded 0, added 645, done

dependencies:
+ @badrap/result 0.2.13
+ @fortawesome/fontawesome-svg-core 6.5.1
+ @fortawesome/free-solid-svg-icons 6.5.1
+ @fortawesome/react-fontawesome 0.2.0
+ @hello-pangea/dnd 16.5.0
+ @mantine/charts 7.6.2
+ @mantine/core 7.6.2
+ @mantine/dates 7.6.2
+ @mantine/form 7.6.2
+ @mantine/hooks 7.6.2
+ @mantine/notifications 7.6.2
+ @mantine/tiptap 7.6.2
+ @mantine/vanilla-extract 7.6.2
+ @tabler/icons-react 2.47.0
+ @tanstack/react-router 1.20.0
+ @tanstack/react-virtual 3.1.3
+ @tauri-apps/api 1.5.3
+ @tiptap/extension-link 2.2.4
+ @tiptap/extension-placeholder 2.2.4
+ @tiptap/extension-underline 2.2.4
+ @tiptap/pm 2.2.4
+ @tiptap/react 2.2.4
+ @tiptap/starter-kit 2.2.4
+ @types/dom-to-image 2.6.7
+ @vitejs/plugin-react-swc 3.6.0
+ chessground 9.0.4
+ chessops 0.14.0
+ clsx 2.1.0
+ dayjs 1.11.10
+ dom-to-image 2.6.0
+ fast-deep-equal 3.1.3
+ fuse.js 7.0.0
+ i18next 23.11.5
+ immer 10.0.4
+ jotai 2.7.0
+ mantine-contextmenu 7.6.2
+ mantine-datatable 7.6.1
+ mantine-flagpack 4.0.0
+ react 18.2.0
+ react-contenteditable 3.3.7
+ react-dom 18.2.0
+ react-draggable 4.4.6
+ react-helmet 6.1.0
+ react-hotkeys-hook 4.5.0
+ react-i18next 14.1.2
+ react-markdown 9.0.1
+ react-mosaic-component 6.1.0
+ recharts 2.12.2
+ rehype-raw 7.0.0
+ remark-gfm 4.0.0
+ swr 2.2.5
+ tauri-plugin-log-api 0.0.0
+ tiptap-markdown 0.8.9
+ ts-fsrs 3.5.1
+ ts-pattern 5.0.8
+ use-zustand 0.0.4
+ vite 5.1.6
+ zod 3.22.4
+ zustand 4.5.2

devDependencies:
+ @biomejs/biome 1.6.1
+ @tanstack/router-vite-plugin 1.20.0
+ @tauri-apps/cli 1.5.11
+ @types/lodash 4.17.0
+ @types/node 20.11.27
+ @types/react 18.2.65
+ @types/react-dom 18.2.22
+ @types/react-helmet 6.1.11
+ @types/react-virtualized-auto-sizer 1.0.4
+ @types/react-window 1.8.8
+ @types/react-window-infinite-loader 1.0.9
+ @typescript-eslint/eslint-plugin 7.2.0
+ @typescript-eslint/parser 7.2.0
+ @vanilla-extract/css 1.14.1
+ @vanilla-extract/vite-plugin 4.0.6
+ jsdom 24.0.0
+ typescript 5.4.2
+ vitest 1.3.1

Done in 3.5s using pnpm v9.15.9
Patching scripts
patching script interpreter paths in node_modules/@badrap node_modules/@biomejs node_modules/@eslint node_modules/@eslint-community node_modules/@fortawesome node_modules/@hello-pangea node_modules/@mantine node_modules/@tabler node_modules/@tanstack node_modules/@tauri-apps node_modules/@tiptap node_modules/@types node_modules/@typescript-eslint node_modules/@vanilla-extract node_modules/@vitejs node_modules/chessground node_modules/chessops node_modules/clsx node_modules/dayjs node_modules/dom-to-image node_modules/eslint node_modules/eslint-scope node_modules/eslint-visitor-keys node_modules/fast-deep-equal node_modules/fuse.js node_modules/i18next node_modules/immer node_modules/jotai node_modules/jsdom node_modules/mantine-contextmenu node_modules/mantine-datatable node_modules/mantine-flagpack node_modules/prettier node_modules/react node_modules/react-contenteditable node_modules/react-dom node_modules/react-draggable node_modules/react-helmet node_modules/react-hotkeys-hook node_modules/react-i18next node_modules/react-markdown node_modules/react-mosaic-component node_modules/recharts node_modules/rehype-raw node_modules/remark-gfm node_modules/swr node_modules/tauri-plugin-log-api node_modules/tiptap-markdown node_modules/ts-fsrs node_modules/ts-pattern node_modules/typescript node_modules/use-zustand node_modules/vite node_modules/vitest node_modules/zod node_modules/zustand node_modules/.bin node_modules/.modules.yaml node_modules/.pnpm
node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.bin/vitest: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.bin/biome: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.bin/tauri: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/prop-types@15.8.1/node_modules/prop-types/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/loose-envify@1.4.0/node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/react@18.2.0/node_modules/react/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/scheduler@0.23.0/node_modules/scheduler/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/react-dom@18.2.0_react@18.2.0/node_modules/react-dom/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/invariant@2.2.4/node_modules/invariant/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/react-transition-group@4.4.5_react-dom@18.2.0_react@18.2.0__react@18.2.0/node_modules/react-transition-group/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/prosemirror-markdown@1.12.0/node_modules/prosemirror-markdown/node_modules/.bin/markdown-it: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/markdown-it@14.0.0/node_modules/markdown-it/bin/markdown-it.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@vitejs+plugin-react-swc@3.6.0_vite@5.1.6_@types+node@20.11.27_/node_modules/@vitejs/plugin-react-swc/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/esbuild@0.19.12/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vite@5.1.6_@types+node@20.11.27/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vite@5.1.6_@types+node@20.11.27/node_modules/vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@5.1.6_@types+node@20.11.27/node_modules/vite/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss@8.4.35/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/nanoid@3.3.7/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/rollup@4.13.0/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/dom-to-image@2.6.0/node_modules/dom-to-image/bower_components/ocrad-bower/ocrad-0.23-pre1/testsuite/check.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/dom-to-image@2.6.0/node_modules/dom-to-image/bower_components/ocrad-bower/ocrad-0.23-pre1/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/dom-to-image@2.6.0/node_modules/dom-to-image/bower_components/js-imagediff/bin/imagediff: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/react-i18next@14.1.2_i18next@23.11.5_react-dom@18.2.0_react@18.2.0__react@18.2.0/node_modules/react-i18next/.husky/pre-commit: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/react-mosaic-component@6.1.0_@types+hoist-non-react-statics@3.3.5_@types+node@20.11.27_@types_wioc42x3m5nncruzki675zqoce/node_modules/react-mosaic-component/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/tiptap-markdown@0.8.9_@tiptap+core@2.2.4_@tiptap+pm@2.2.4_/node_modules/tiptap-markdown/node_modules/.bin/markdown-it: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@biomejs+biome@1.6.1/node_modules/@biomejs/biome/bin/biome: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/prettier@3.2.5/node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@tanstack+router-generator@1.20.0/node_modules/@tanstack/router-generator/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@7.2.0_@typescript-eslint+parser@7.2.0_eslint@8.57.0_typescri_wzpdmwiexubfhzoxmbgh6q7zty/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@7.2.0_@typescript-eslint+parser@7.2.0_eslint@8.57.0_typescri_wzpdmwiexubfhzoxmbgh6q7zty/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@7.2.0_@typescript-eslint+parser@7.2.0_eslint@8.57.0_typescri_wzpdmwiexubfhzoxmbgh6q7zty/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@7.2.0_@typescript-eslint+parser@7.2.0_eslint@8.57.0_typescri_wzpdmwiexubfhzoxmbgh6q7zty/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@7.2.0_eslint@8.57.0_typescript@5.4.2/node_modules/@typescript-eslint/parser/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@7.2.0_eslint@8.57.0_typescript@5.4.2/node_modules/@typescript-eslint/parser/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@7.2.0_eslint@8.57.0_typescript@5.4.2/node_modules/@typescript-eslint/parser/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@7.2.0_typescript@5.4.2/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@7.2.0_typescript@5.4.2/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@7.2.0_typescript@5.4.2/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@tauri-apps+cli@1.5.11/node_modules/@tauri-apps/cli/tauri.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/semver@7.6.0/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/typescript@5.4.2/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/typescript@5.4.2/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/ts-api-utils@1.3.0_typescript@5.4.2/node_modules/ts-api-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/ts-api-utils@1.3.0_typescript@5.4.2/node_modules/ts-api-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint@8.57.0/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint@8.57.0/node_modules/eslint/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@eslint-community+eslint-utils@4.4.0_eslint@8.57.0/node_modules/@eslint-community/eslint-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@eslint+eslintrc@2.1.4/node_modules/@eslint/eslintrc/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/markdown-it@13.0.2/node_modules/markdown-it/bin/markdown-it.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/espree@9.6.1/node_modules/espree/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/acorn-jsx@5.3.2_acorn@8.11.3/node_modules/acorn-jsx/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/acorn@8.11.3/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/cross-spawn@7.0.3/node_modules/cross-spawn/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/which@2.0.2/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/flat-cache@3.2.0/node_modules/flat-cache/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/rimraf@3.0.2/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@typescript-eslint+type-utils@7.2.0_eslint@8.57.0_typescript@5.4.2/node_modules/@typescript-eslint/type-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@7.2.0_eslint@8.57.0_typescript@5.4.2/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@7.2.0_eslint@8.57.0_typescript@5.4.2/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vanilla-extract+css@1.14.1/node_modules/@vanilla-extract/css/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@7.2.0_eslint@8.57.0_typescript@5.4.2/node_modules/@typescript-eslint/utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@7.2.0_eslint@8.57.0_typescript@5.4.2/node_modules/@typescript-eslint/utils/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/cssesc@3.0.0/node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@vanilla-extract+vite-plugin@4.0.6_@types+node@20.11.27_vite@5.1.6_@types+node@20.11.27_/node_modules/@vanilla-extract/vite-plugin/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+core@7.24.0/node_modules/@babel/core/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+core@7.24.0/node_modules/@babel/core/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+core@7.24.0/node_modules/@babel/core/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vanilla-extract+integration@7.1.1_@types+node@20.11.27/node_modules/@vanilla-extract/integration/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vanilla-extract+integration@7.1.1_@types+node@20.11.27/node_modules/@vanilla-extract/integration/node_modules/.bin/vite-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vanilla-extract+integration@7.1.1_@types+node@20.11.27/node_modules/@vanilla-extract/integration/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+generator@7.23.6/node_modules/@babel/generator/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/jsesc@2.5.2/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@babel+helper-compilation-targets@7.23.6/node_modules/@babel/helper-compilation-targets/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+helper-compilation-targets@7.23.6/node_modules/@babel/helper-compilation-targets/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/browserslist@4.23.0/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/browserslist@4.23.0/node_modules/browserslist/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/update-browserslist-db@1.0.13_browserslist@4.23.0/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/update-browserslist-db@1.0.13_browserslist@4.23.0/node_modules/update-browserslist-db/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+parser@7.24.0/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@babel+traverse@7.24.0/node_modules/@babel/traverse/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+template@7.24.0/node_modules/@babel/template/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/json5@2.2.3/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/mlly@1.6.1/node_modules/mlly/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-node@1.3.1_@types+node@20.11.27/node_modules/vite-node/vite-node.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vite-node@1.3.1_@types+node@20.11.27/node_modules/vite-node/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/semver@6.3.1/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/uuid@9.0.1/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vitest@1.3.1_@types+node@20.11.27_jsdom@24.0.0/node_modules/vitest/vitest.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vitest@1.3.1_@types+node@20.11.27_jsdom@24.0.0/node_modules/vitest/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/vitest@1.3.1_@types+node@20.11.27_jsdom@24.0.0/node_modules/vitest/node_modules/.bin/vite-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/vitest@1.3.1_@types+node@20.11.27_jsdom@24.0.0/node_modules/vitest/node_modules/.bin/why-is-node-running: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/why-is-node-running@2.2.2/node_modules/why-is-node-running/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node"
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/markdown-it: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/vite-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/why-is-node-running: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
Finished pnpmConfigHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
     Running beforeBuildCommand `pnpm build-vite`

> en-croissant@0.11.1 build-vite /build/source
> tsc --noEmit && vite build


♻️  Generating routes...
✅ Processed routes in 163ms
vite v5.1.6 building for production...

♻️  Regenerating routes...
✅ Processed routes in 19ms
✓ 8316 modules transformed.
warnings when minifying css:
▲ [WARNING] Transforming this CSS nesting syntax is not supported in the configured target environment ("chrome87", "edge88", "es2020", "firefox78", "safari14") [unsupported-css-nesting]

    <stdin>:9077:37:
      9077 │   [data-mantine-color-scheme="dark"] & {
           ╵                                      ^

  The nesting transform for this case must generate an ":is(...)" but the configured target environment does not support the ":is" pseudo-class.


▲ [WARNING] Transforming this CSS nesting syntax is not supported in the configured target environment ("chrome87", "edge88", "es2020", "firefox78", "safari14") [unsupported-css-nesting]

    <stdin>:9080:38:
      9080 │   [data-mantine-color-scheme="light"] & {
           ╵                                       ^

  The nesting transform for this case must generate an ":is(...)" but the configured target environment does not support the ":is" pseudo-class.


▲ [WARNING] Transforming this CSS nesting syntax is not supported in the configured target environment ("chrome87", "edge88", "es2020", "firefox78", "safari14") [unsupported-css-nesting]

    <stdin>:9088:37:
      9088 │   [data-mantine-color-scheme="dark"] & {
           ╵                                      ^

  The nesting transform for this case must generate an ":is(...)" but the configured target environment does not support the ":is" pseudo-class.


▲ [WARNING] Transforming this CSS nesting syntax is not supported in the configured target environment ("chrome87", "edge88", "es2020", "firefox78", "safari14") [unsupported-css-nesting]

    <stdin>:9091:38:
      9091 │   [data-mantine-color-scheme="light"] & {
           ╵                                       ^

  The nesting transform for this case must generate an ":is(...)" but the configured target environment does not support the ":is" pseudo-class.


▲ [WARNING] Transforming this CSS nesting syntax is not supported in the configured target environment ("chrome87", "edge88", "es2020", "firefox78", "safari14") [unsupported-css-nesting]

    <stdin>:9103:37:
      9103 │   [data-mantine-color-scheme="dark"] & {
           ╵                                      ^

  The nesting transform for this case must generate an ":is(...)" but the configured target environment does not support the ":is" pseudo-class.


▲ [WARNING] Transforming this CSS nesting syntax is not supported in the configured target environment ("chrome87", "edge88", "es2020", "firefox78", "safari14") [unsupported-css-nesting]

    <stdin>:9106:38:
      9106 │   [data-mantine-color-scheme="light"] & {
           ╵                                       ^

  The nesting transform for this case must generate an ":is(...)" but the configured target environment does not support the ":is" pseudo-class.


▲ [WARNING] Transforming this CSS nesting syntax is not supported in the configured target environment ("chrome87", "edge88", "es2020", "firefox78", "safari14") [unsupported-css-nesting]

    <stdin>:9501:37:
      9501 │   [data-mantine-color-scheme="dark"] & {
           ╵                                      ^

  The nesting transform for this case must generate an ":is(...)" but the configured target environment does not support the ":is" pseudo-class.


▲ [WARNING] Transforming this CSS nesting syntax is not supported in the configured target environment ("chrome87", "edge88", "es2020", "firefox78", "safari14") [unsupported-css-nesting]

    <stdin>:9504:38:
      9504 │   [data-mantine-color-scheme="light"] & {
           ╵                                       ^

  The nesting transform for this case must generate an ":is(...)" but the configured target environment does not support the ":is" pseudo-class.


dist/index.html            0.29 kB │ gzip:     0.20 kB
dist/assets/index.css    258.95 kB │ gzip:    37.20 kB
dist/assets/index.js   3,798.74 kB │ gzip: 1,149.63 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 11.60s
   Compiling proc-macro2 v1.0.79
   Compiling unicode-ident v1.0.12
   Compiling serde v1.0.197
   Compiling libc v0.2.153
   Compiling autocfg v1.1.0
   Compiling pkg-config v0.3.30
   Compiling cfg-if v1.0.0
   Compiling smallvec v1.13.1
   Compiling version_check v0.9.4
   Compiling hashbrown v0.14.3
   Compiling equivalent v1.0.1
   Compiling heck v0.4.1
   Compiling winnow v0.6.5
   Compiling once_cell v1.19.0
   Compiling target-lexicon v0.12.14
   Compiling version-compare v0.1.1
   Compiling syn v1.0.109
   Compiling memchr v2.7.4
   Compiling pin-project-lite v0.2.13
   Compiling value-bag v1.8.0
   Compiling lock_api v0.4.11
   Compiling parking_lot_core v0.9.9
   Compiling futures-core v0.3.30
   Compiling indexmap v2.2.5
   Compiling log v0.4.21
   Compiling siphasher v0.3.11
   Compiling ppv-lite86 v0.2.17
   Compiling slab v0.4.9
   Compiling futures-io v0.3.30
   Compiling quote v1.0.35
   Compiling cfg-expr v0.15.7
   Compiling syn v2.0.52
   Compiling futures-sink v0.3.30
   Compiling thiserror v1.0.63
   Compiling jobserver v0.1.28
   Compiling scopeguard v1.2.0
   Compiling futures-channel v0.3.30
   Compiling pin-utils v0.1.0
   Compiling futures-task v0.3.30
   Compiling ahash v0.8.11
   Compiling cc v1.0.90
   Compiling zerocopy v0.7.32
   Compiling allocator-api2 v0.2.16
   Compiling getrandom v0.2.12
   Compiling itoa v1.0.10
   Compiling bitflags v1.3.2
   Compiling winnow v0.5.40
   Compiling getrandom v0.1.16
   Compiling crossbeam-utils v0.8.20
   Compiling rand_core v0.6.4
   Compiling fnv v1.0.7
   Compiling rand_chacha v0.3.1
   Compiling typenum v1.17.0
   Compiling bitflags v2.4.2
   Compiling parking_lot v0.12.1
   Compiling rand_core v0.5.1
   Compiling rand v0.8.5
   Compiling generic-array v0.14.7
   Compiling anyhow v1.0.81
   Compiling rand_chacha v0.2.2
   Compiling rand_pcg v0.2.1
   Compiling rand v0.7.3
   Compiling phf_shared v0.10.0
   Compiling phf_shared v0.8.0
   Compiling proc-macro-error-attr v1.0.4
   Compiling semver v1.0.22
   Compiling proc-macro-hack v0.5.20+deprecated
   Compiling proc-macro-error v1.0.4
   Compiling phf_generator v0.10.0
   Compiling tracing-core v0.1.32
   Compiling phf_codegen v0.10.0
   Compiling string_cache_codegen v0.5.2
   Compiling vcpkg v0.2.15
   Compiling signal-hook-registry v1.4.1
   Compiling socket2 v0.5.6
   Compiling phf_generator v0.8.0
   Compiling num_cpus v1.16.0
   Compiling mio v0.8.11
   Compiling markup5ever v0.11.0
   Compiling byteorder v1.5.0
   Compiling phf_codegen v0.8.0
   Compiling unicode-segmentation v1.11.0
   Compiling selectors v0.22.0
   Compiling cfg-expr v0.9.1
   Compiling strsim v0.10.0
   Compiling heck v0.3.3
   Compiling version-compare v0.0.11
   Compiling ident_case v1.0.1
   Compiling rustc_version v0.4.0
   Compiling ryu v1.0.17
   Compiling convert_case v0.4.0
   Compiling phf_shared v0.11.2
   Compiling serde_json v1.0.114
   Compiling rustix v0.38.31
   Compiling parking v2.2.0
   Compiling openssl-sys v0.9.101
   Compiling concurrent-queue v2.4.0
   Compiling phf_generator v0.11.2
   Compiling num-traits v0.2.18
   Compiling linux-raw-sys v0.4.13
   Compiling new_debug_unreachable v1.0.4
   Compiling httparse v1.8.0
   Compiling darling_core v0.20.8
   Compiling precomputed-hash v0.1.1
   Compiling percent-encoding v2.3.1
   Compiling simd-adler32 v0.3.7
   Compiling try-lock v0.2.5
   Compiling mac v0.1.1
   Compiling gio v0.15.12
   Compiling tinyvec_macros v0.1.1
   Compiling tower-service v0.3.2
   Compiling tinyvec v1.6.0
   Compiling form_urlencoded v1.2.1
   Compiling want v0.3.1
   Compiling futf v0.1.5
   Compiling crypto-common v0.1.6
   Compiling ring v0.17.8
   Compiling crc32fast v1.4.2
   Compiling dtoa v1.0.9
   Compiling fastrand v2.0.1
   Compiling atomic-waker v1.1.2
   Compiling utf-8 v0.7.6
   Compiling tendril v0.4.3
   Compiling dtoa-short v0.3.4
   Compiling block-buffer v0.10.4
   Compiling phf v0.10.1
   Compiling wayland-sys v0.31.1
   Compiling unicode-normalization v0.1.23
   Compiling indexmap v1.9.3
   Compiling memoffset v0.9.0
   Compiling libloading v0.8.3
   Compiling foreign-types-shared v0.1.1
   Compiling unicode-bidi v0.3.15
   Compiling stable_deref_trait v1.2.0
   Compiling itoa v0.4.8
   Compiling matches v0.1.10
   Compiling openssl v0.10.64
   Compiling adler v1.0.2
   Compiling nodrop v0.1.14
   Compiling subtle v2.5.0
   Compiling alloc-no-stdlib v2.0.4
   Compiling digest v0.10.7
   Compiling servo_arc v0.1.1
   Compiling miniz_oxide v0.7.2
   Compiling alloc-stdlib v0.2.2
   Compiling idna v0.5.0
   Compiling cssparser v0.27.2
   Compiling phf_macros v0.8.0
   Compiling html5ever v0.26.0
   Compiling derive_more v0.99.17
   Compiling serde_derive v1.0.197
   Compiling thiserror-impl v1.0.63
   Compiling futures-macro v0.3.30
   Compiling tracing-attributes v0.1.27
   Compiling tokio-macros v2.2.0
   Compiling cssparser-macros v0.6.1
   Compiling futures-util v0.3.30
   Compiling darling_macro v0.20.8
   Compiling phf_macros v0.11.2
   Compiling phf v0.8.0
   Compiling ctor v0.2.7
   Compiling openssl-macros v0.1.1
   Compiling darling v0.20.8
   Compiling serde_with_macros v3.7.0
   Compiling tracing v0.1.40
   Compiling dlib v0.5.2
   Compiling foreign-types v0.3.2
   Compiling fxhash v0.2.1
   Compiling field-offset v0.3.6
   Compiling wayland-backend v0.3.3
   Compiling uuid v1.7.0
   Compiling native-tls v0.2.11
   Compiling hashbrown v0.12.3
   Compiling spin v0.9.8
   Compiling untrusted v0.9.0
   Compiling thin-slice v0.1.1
   Compiling cfb v0.7.3
   Compiling flate2 v1.0.31
   Compiling brotli-decompressor v2.5.1
   Compiling event-listener v4.0.3
   Compiling aho-corasick v1.1.2
   Compiling quick-xml v0.31.0
   Compiling futures-executor v0.3.30
   Compiling gtk v0.15.5
   Compiling downcast-rs v1.2.0
   Compiling cpufeatures v0.2.12
   Compiling regex-syntax v0.8.2
   Compiling scoped-tls v1.0.1
   Compiling lazy_static v1.4.0
   Compiling same-file v1.0.6
   Compiling openssl-probe v0.1.5
   Compiling walkdir v2.5.0
   Compiling wayland-scanner v0.31.1
   Compiling brotli v3.4.0
   Compiling event-listener-strategy v0.4.0
   Compiling infer v0.13.0
   Compiling phf v0.11.2
   Compiling fdeflate v0.3.4
   Compiling event-listener v5.2.0
   Compiling zvariant_utils v1.0.1
   Compiling toml_datetime v0.6.5
   Compiling serde_spanned v0.6.5
   Compiling toml v0.5.11
   Compiling toml_edit v0.22.7
   Compiling toml_edit v0.19.15
   Compiling string_cache v0.8.7
   Compiling bytes v1.5.0
   Compiling tokio v1.36.0
   Compiling system-deps v5.0.0
   Compiling http v0.2.12
   Compiling url v2.5.0
   Compiling treediff v4.0.3
   Compiling proc-macro-crate v1.3.1
   Compiling toml v0.8.11
   Compiling soup2-sys v0.2.0
   Compiling http-body v0.4.6
   Compiling system-deps v6.2.0
warning: soup2-sys@0.2.0: 
error: failed to run custom build command for `soup2-sys v0.2.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/soup2-sys-a31377c2a3a70ab1/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-env-changed=LIBSOUP_2.4_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=
  pkg-config exited with status code 1
  > PKG_CONFIG_PATH=/nix/store/m4mkwpd2cppymh226x9wv8in76d3jsnf-librsvg-2.60.0-dev/lib/pkgconfig:/nix/store/adzh287p7iwf5j6l9xkffzcm9vbszjvw-glib-2.84.3-dev/lib/pkgconfig:/nix/store/qjh11kgxv245166f27017hwx2fvmwh8p-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/27v2754nlv9l8fddajj3p95lidk8dmf6-libffi-3.5.1-dev/lib/pkgconfig:/nix/store/pjj7252yq7aahg22ws3w8y6vnqc7p2wx-gdk-pixbuf-2.42.12-dev/lib/pkgconfig:/nix/store/6qhymvvy6a0llfcd04za39q79v0pan4p-libtiff-4.7.0-dev/lib/pkgconfig:/nix/store/q1aig345yg8qkzb5y618xc14jr5rcs0x-libdeflate-1.24/lib/pkgconfig:/nix/store/rlxjbpk3xwhjpm0p4blpmqzlmsdhxkrg-libjpeg-turbo-3.1.1-dev/lib/pkgconfig:/nix/store/9yam7xvh7shxyljlqxgas6g1d334m040-libwebp-1.6.0/lib/pkgconfig:/nix/store/jbhjq9z55h0dmr0lri4ka17kqwg5hr8q-xz-5.8.1-dev/lib/pkgconfig:/nix/store/6rdhi9vyk3h67nhkwl0n7q0b6hl3xiza-zstd-1.5.7-dev/lib/pkgconfig:/nix/store/hzwap6hwcy1i6hg5ncd81fja5cxakd3m-libpng-apng-1.6.47-dev/lib/pkgconfig:/nix/store/rvsqx3zv5m70i8gaax9xbwsqkrjgaaqi-cairo-1.18.4-dev/lib/pkgconfig:/nix/store/aprzd6vp6qk97ac07wlfdj7c3j5a1mbz-fontconfig-2.16.2-dev/lib/pkgconfig:/nix/store/33yfg3y5wiaj8gcgayzpqzpbq5y4xpjw-freetype-2.13.3-dev/lib/pkgconfig:/nix/store/aiwxfww5i8zglrampy652fr268qly7l2-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/lnab2vg7mcwddh63rimw1vh82nplzsxj-brotli-1.1.0-dev/lib/pkgconfig:/nix/store/c2dv7ggdgyhqzb2qkqxfa1a7jgm5vi2y-pixman-0.46.2/lib/pkgconfig:/nix/store/s06x2x8crgl66mknq5c4qva743nlwnb3-libXext-1.3.6-dev/lib/pkgconfig:/nix/store/qhvm95gw289avzqxyy1mlwgd4bv6bqxm-xorgproto-2024.1/share/pkgconfig:/nix/store/bygzmv1g485qjd8rcz2hqs3faznj2jlc-libXau-1.0.12-dev/lib/pkgconfig:/nix/store/30my7y37fgs9qchgzfl9zap0spprmy6r-libXrender-0.9.12-dev/lib/pkgconfig:/nix/store/wffdrj7bhy2nlmx7xmyss28bw05dlkgc-libX11-1.8.12-dev/lib/pkgconfig:/nix/store/wna53ys46rcackj04m06yg993db6qr71-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/5b4gn3jqabyqwbnz495wd2pqjs6ad7xl-gtk+3-3.24.49-dev/lib/pkgconfig:/nix/store/m899fawznma9nrs54db8qd3lf66937iz-at-spi2-core-2.56.2-dev/lib/pkgconfig:/nix/store/l07gpn303qz2c1iiff84yd1vnwjh19sr-dbus-1.14.10-dev/lib/pkgconfig:/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/lib/pkgconfig:/nix/store/wx42snng6wv07qhqixkpmncsv3y40lf5-fribidi-1.0.16-dev/lib/pkgconfig:/nix/store/nf7mzdcnf321w9gsn8y84xz0mdfm9488-gsettings-desktop-schemas-48.0/share/pkgconfig:/nix/store/926c9p7ydll98m1155iindhagl0pk9pc-libICE-1.1.2-dev/lib/pkgconfig:/nix/store/qip3g0rlhw4i9pjl8iywxjzizm0jjp0d-libSM-1.2.6-dev/lib/pkgconfig:/nix/store/9y2wrav13xdsri0sh7v01sbq5is468xx-xtrans-1.6.0/share/pkgconfig:/nix/store/l4k1bs88l9bbgx4w1ar6y90mw72wxg6q-libXcomposite-0.4.6-dev/lib/pkgconfig:/nix/store/5bj6iwib4r30i593663584dih7v07x24-libXfixes-6.0.1-dev/lib/pkgconfig:/nix/store/5hpqfhc84k1453nyyagcgc1i72i5l513-libXcursor-1.2.3-dev/lib/pkgconfig:/nix/store/111jffi5bqm0adk8m0gw126r2haakspf-libXdamage-1.1.6-dev/lib/pkgconfig:/nix/store/x413wr2qmlnm8fmj42cmgxpdfhvvzgl3-libXi-1.8.2-dev/lib/pkgconfig:/nix/store/j4qzz91n1byzhxng3lb0w1a0fwnlmh3c-libXrandr-1.5.4-dev/lib/pkgconfig:/nix/store/baf1b1dp02v49gfsaxbsqbrlckq72ba9-pango-1.56.3-dev/lib/pkgconfig:/nix/store/wc9bdrifnj4nbah1x9ig4cprknn7n1g2-harfbuzz-11.2.1-dev/lib/pkgconfig:/nix/store/q8rsixvvm01wwfzss3wygyih3b1fqagq-graphite2-1.3.14-dev/lib/pkgconfig:/nix/store/r9adr89dmwaz8k8sp3swk6vmklg8wf0l-libXft-2.3.9-dev/lib/pkgconfig:/nix/store/6pipaj1zl7612rw1bacjr2z3dbra6sj6-libglvnd-1.7.0-dev/lib/pkgconfig:/nix/store/qnfz938v4syk4s4da0fv7gz3z3w7q9ad-wayland-1.24.0-dev/lib/pkgconfig:/nix/store/jmhp7qp0j3pskd9aydi6xpqqsh8chprh-wayland-protocols-1.45/share/pkgconfig:/nix/store/xhmg7fig87ky4zlzljpidhj17j7wcg9w-libXinerama-1.1.5-dev/lib/pkgconfig:/nix/store/ami7qkzwxzx4dbvmmw9670i2rmvy3xng-cups-2.4.12-dev/lib/pkgconfig:/nix/store/x24z5ch3myas15g06jb7g0zwd6q9y42w-gmp-with-cxx-6.3.0-dev/lib/pkgconfig:/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/lib/pkgconfig:/nix/store/ly58p47jxfjwknsv75h9x5aq3mhqmgmq-libsoup-3.6.5-dev/lib/pkgconfig:/nix/store/jfwi4m446dd6nhc3m1x6pc85s6bm6zyi-webkitgtk-2.48.5+abi=4.1-dev/lib/pkgconfig:/nix/store/bsf9gpzrhysqfzsz76zyqba6wdk59fp1-gstreamer-1.26.0-dev/lib/pkgconfig:/nix/store/jxdsj8s2w5gm27ad360j3ckhawk6ma23-gst-plugins-base-1.26.0-dev/lib/pkgconfig:/nix/store/77vps4a5q7ny4jbpzjmwc63g77s4rpvd-libdrm-2.4.124-dev/lib/pkgconfig:/nix/store/2mn4k0z45qcdd2avi1f98hnqw3zcspdw-gst-plugins-bad-1.26.0-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags libsoup-2.4 libsoup-2.4 >= 2.62

  The system library `libsoup-2.4` required by crate `soup2-sys` was not found.
  The file `libsoup-2.4.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/m4mkwpd2cppymh226x9wv8in76d3jsnf-librsvg-2.60.0-dev/lib/pkgconfig
      - /nix/store/adzh287p7iwf5j6l9xkffzcm9vbszjvw-glib-2.84.3-dev/lib/pkgconfig
      - /nix/store/qjh11kgxv245166f27017hwx2fvmwh8p-zlib-1.3.1-dev/lib/pkgconfig
      - /nix/store/27v2754nlv9l8fddajj3p95lidk8dmf6-libffi-3.5.1-dev/lib/pkgconfig
      - /nix/store/pjj7252yq7aahg22ws3w8y6vnqc7p2wx-gdk-pixbuf-2.42.12-dev/lib/pkgconfig
      - /nix/store/6qhymvvy6a0llfcd04za39q79v0pan4p-libtiff-4.7.0-dev/lib/pkgconfig
      - /nix/store/q1aig345yg8qkzb5y618xc14jr5rcs0x-libdeflate-1.24/lib/pkgconfig
      - /nix/store/rlxjbpk3xwhjpm0p4blpmqzlmsdhxkrg-libjpeg-turbo-3.1.1-dev/lib/pkgconfig
      - /nix/store/9yam7xvh7shxyljlqxgas6g1d334m040-libwebp-1.6.0/lib/pkgconfig
      - /nix/store/jbhjq9z55h0dmr0lri4ka17kqwg5hr8q-xz-5.8.1-dev/lib/pkgconfig
      - /nix/store/6rdhi9vyk3h67nhkwl0n7q0b6hl3xiza-zstd-1.5.7-dev/lib/pkgconfig
      - /nix/store/hzwap6hwcy1i6hg5ncd81fja5cxakd3m-libpng-apng-1.6.47-dev/lib/pkgconfig
      - /nix/store/rvsqx3zv5m70i8gaax9xbwsqkrjgaaqi-cairo-1.18.4-dev/lib/pkgconfig
      - /nix/store/aprzd6vp6qk97ac07wlfdj7c3j5a1mbz-fontconfig-2.16.2-dev/lib/pkgconfig
      - /nix/store/33yfg3y5wiaj8gcgayzpqzpbq5y4xpjw-freetype-2.13.3-dev/lib/pkgconfig
      - /nix/store/aiwxfww5i8zglrampy652fr268qly7l2-bzip2-1.0.8-dev/lib/pkgconfig
      - /nix/store/lnab2vg7mcwddh63rimw1vh82nplzsxj-brotli-1.1.0-dev/lib/pkgconfig
      - /nix/store/c2dv7ggdgyhqzb2qkqxfa1a7jgm5vi2y-pixman-0.46.2/lib/pkgconfig
      - /nix/store/s06x2x8crgl66mknq5c4qva743nlwnb3-libXext-1.3.6-dev/lib/pkgconfig
      - /nix/store/qhvm95gw289avzqxyy1mlwgd4bv6bqxm-xorgproto-2024.1/share/pkgconfig
      - /nix/store/bygzmv1g485qjd8rcz2hqs3faznj2jlc-libXau-1.0.12-dev/lib/pkgconfig
      - /nix/store/30my7y37fgs9qchgzfl9zap0spprmy6r-libXrender-0.9.12-dev/lib/pkgconfig
      - /nix/store/wffdrj7bhy2nlmx7xmyss28bw05dlkgc-libX11-1.8.12-dev/lib/pkgconfig
      - /nix/store/wna53ys46rcackj04m06yg993db6qr71-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/5b4gn3jqabyqwbnz495wd2pqjs6ad7xl-gtk+3-3.24.49-dev/lib/pkgconfig
      - /nix/store/m899fawznma9nrs54db8qd3lf66937iz-at-spi2-core-2.56.2-dev/lib/pkgconfig
      - /nix/store/l07gpn303qz2c1iiff84yd1vnwjh19sr-dbus-1.14.10-dev/lib/pkgconfig
      - /nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/lib/pkgconfig
      - /nix/store/wx42snng6wv07qhqixkpmncsv3y40lf5-fribidi-1.0.16-dev/lib/pkgconfig
      - /nix/store/nf7mzdcnf321w9gsn8y84xz0mdfm9488-gsettings-desktop-schemas-48.0/share/pkgconfig
      - /nix/store/926c9p7ydll98m1155iindhagl0pk9pc-libICE-1.1.2-dev/lib/pkgconfig
      - /nix/store/qip3g0rlhw4i9pjl8iywxjzizm0jjp0d-libSM-1.2.6-dev/lib/pkgconfig
      - /nix/store/9y2wrav13xdsri0sh7v01sbq5is468xx-xtrans-1.6.0/share/pkgconfig
      - /nix/store/l4k1bs88l9bbgx4w1ar6y90mw72wxg6q-libXcomposite-0.4.6-dev/lib/pkgconfig
      - /nix/store/5bj6iwib4r30i593663584dih7v07x24-libXfixes-6.0.1-dev/lib/pkgconfig
      - /nix/store/5hpqfhc84k1453nyyagcgc1i72i5l513-libXcursor-1.2.3-dev/lib/pkgconfig
      - /nix/store/111jffi5bqm0adk8m0gw126r2haakspf-libXdamage-1.1.6-dev/lib/pkgconfig
      - /nix/store/x413wr2qmlnm8fmj42cmgxpdfhvvzgl3-libXi-1.8.2-dev/lib/pkgconfig
      - /nix/store/j4qzz91n1byzhxng3lb0w1a0fwnlmh3c-libXrandr-1.5.4-dev/lib/pkgconfig
      - /nix/store/baf1b1dp02v49gfsaxbsqbrlckq72ba9-pango-1.56.3-dev/lib/pkgconfig
      - /nix/store/wc9bdrifnj4nbah1x9ig4cprknn7n1g2-harfbuzz-11.2.1-dev/lib/pkgconfig
      - /nix/store/q8rsixvvm01wwfzss3wygyih3b1fqagq-graphite2-1.3.14-dev/lib/pkgconfig
      - /nix/store/r9adr89dmwaz8k8sp3swk6vmklg8wf0l-libXft-2.3.9-dev/lib/pkgconfig
      - /nix/store/6pipaj1zl7612rw1bacjr2z3dbra6sj6-libglvnd-1.7.0-dev/lib/pkgconfig
      - /nix/store/qnfz938v4syk4s4da0fv7gz3z3w7q9ad-wayland-1.24.0-dev/lib/pkgconfig
      - /nix/store/jmhp7qp0j3pskd9aydi6xpqqsh8chprh-wayland-protocols-1.45/share/pkgconfig
      - /nix/store/xhmg7fig87ky4zlzljpidhj17j7wcg9w-libXinerama-1.1.5-dev/lib/pkgconfig
      - /nix/store/ami7qkzwxzx4dbvmmw9670i2rmvy3xng-cups-2.4.12-dev/lib/pkgconfig
      - /nix/store/x24z5ch3myas15g06jb7g0zwd6q9y42w-gmp-with-cxx-6.3.0-dev/lib/pkgconfig
      - /nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/lib/pkgconfig
      - /nix/store/ly58p47jxfjwknsv75h9x5aq3mhqmgmq-libsoup-3.6.5-dev/lib/pkgconfig
      - /nix/store/jfwi4m446dd6nhc3m1x6pc85s6bm6zyi-webkitgtk-2.48.5+abi=4.1-dev/lib/pkgconfig
      - /nix/store/bsf9gpzrhysqfzsz76zyqba6wdk59fp1-gstreamer-1.26.0-dev/lib/pkgconfig
      - /nix/store/jxdsj8s2w5gm27ad360j3ckhawk6ma23-gst-plugins-base-1.26.0-dev/lib/pkgconfig
      - /nix/store/77vps4a5q7ny4jbpzjmwc63g77s4rpvd-libdrm-2.4.124-dev/lib/pkgconfig
      - /nix/store/2mn4k0z45qcdd2avi1f98hnqw3zcspdw-gst-plugins-bad-1.26.0-dev/lib/pkgconfig

  HINT: you may need to install a package such as libsoup-2.4, libsoup-2.4-dev or libsoup-2.4-devel.

warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app
```
And while this unbreaks the CLI itself, that only seems to be because webkitgtk is actually an unused dependency here now. So thanks for accidentally catching that!
