From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prettier-plugin-jinja-template: Cannot find module 'prettier/doc'
Date: Fri, 24 Jul 2026 17:18:42 +0000
Message-ID: <545304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545304
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I can't use prettier-plugin-jinja-template with prettier via prettier's `plugins` argument.

### Steps to reproduce

`nix build --impure --expr 'let pkgs = import ./. {}; in { prettier = pkgs.prettier.override { plugins = [ pkgs.prettier-plugin-jinja-template ]; }; }' prettier`

in a nixpkgs checkout.

### Expected behaviour

It should build successfully.

### Screenshots

_No response_

### Relevant log output
```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vdvg155f3ffvv7fjwvfchbpsy4s94waw-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/8wl085fq5vg4sykybikbccsdywkmdln2-yarn-4.14-support.patch
patching file .yarnrc.yml
patching file yarn.lock
Hunk #1 succeeded at 2 with fuzz 1.
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing yarnBerryConfigHook
Validating consistency between /build/source/yarn.lock and /nix/store/i56zlrcw9qv5dvgscd0481k5s3icj879-offline/yarn.lock
Validating consistency of missing-hashes.json
[94m➤[39m YN0000: Successfully set enableTelemetry to [33mfalse[39m
[94m➤[39m YN0000: Successfully set enableGlobalCache to [33mfalse[39m
[94m➤[39m YN0000: · [1mYarn 4.14.1[22m
[94m➤[39m [90mYN0000[39m: ┌ Resolution step
[94m➤[39m [90mYN0000[39m: └ Completed
[94m➤[39m [90mYN0000[39m: ┌ Post-resolution validation
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN0002]8;;: │ [38;5;173mprettier[39m[38;5;111m@[39m[38;5;111mworkspace:.[39m doesn't provide [38;5;166m@types/[39m[38;5;173mnode[39m ([38;5;111mpd5d66d[39m), requested by [38;5;173mknip[39m.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN0002]8;;: │ [38;5;173mprettier[39m[38;5;111m@[39m[38;5;111mworkspace:.[39m doesn't provide [38;5;173mrollup[39m ([38;5;111mpd38a67[39m), requested by [38;5;173mrollup-plugin-license[39m.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN0086]8;;: │ Some peer dependencies are incorrectly met by your project; run [38;5;111myarn explain peer-requirements <hash>[39m for details, where [38;5;111m<hash>[39m is the six-letter p-prefixed code.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN0086]8;;: │ Some peer dependencies are incorrectly met by dependencies; run [38;5;111myarn explain peer-requirements[39m for details.
[94m➤[39m [90mYN0000[39m: └ Completed
[94m➤[39m [90mYN0000[39m: ┌ Fetch step
[94m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN0013]8;;: │ A package was added to the project, and [38;5;220m80[39m were removed ([38;5;70m- 146.26 MiB[39m).
[94m➤[39m [90mYN0000[39m: └ Completed in 1s 603ms
[94m➤[39m [90mYN0000[39m: ┌ Link step
[94m➤[39m [90mYN0000[39m: └ Completed in 2s 170ms
[93m➤[39m YN0000: · Done with warnings in 3s 955ms
Running patchShebangs in between the Link and the Build step...
patching script interpreter paths in node_modules
node_modules/exit-x/test/fixtures/create-files.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fmmhdx9k95s8iqag7zip533mbl3f27sw-bash-5.3p9/bin/bash"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/fmmhdx9k95s8iqag7zip533mbl3f27sw-bash-5.3p9/bin/sh"
node_modules/open-editor/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/fmmhdx9k95s8iqag7zip533mbl3f27sw-bash-5.3p9/bin/sh"
[94m➤[39m YN0000: · [1mYarn 4.14.1[22m
[94m➤[39m [90mYN0000[39m: ┌ Resolution step
[94m➤[39m [90mYN0000[39m: └ Completed
[94m➤[39m [90mYN0000[39m: ┌ Post-resolution validation
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN0002]8;;: │ [38;5;173mprettier[39m[38;5;111m@[39m[38;5;111mworkspace:.[39m doesn't provide [38;5;166m@types/[39m[38;5;173mnode[39m ([38;5;111mpd5d66d[39m), requested by [38;5;173mknip[39m.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN0002]8;;: │ [38;5;173mprettier[39m[38;5;111m@[39m[38;5;111mworkspace:.[39m doesn't provide [38;5;173mrollup[39m ([38;5;111mpd38a67[39m), requested by [38;5;173mrollup-plugin-license[39m.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN0086]8;;: │ Some peer dependencies are incorrectly met by your project; run [38;5;111myarn explain peer-requirements <hash>[39m for details, where [38;5;111m<hash>[39m is the six-letter p-prefixed code.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN0086]8;;: │ Some peer dependencies are incorrectly met by dependencies; run [38;5;111myarn explain peer-requirements[39m for details.
[94m➤[39m [90mYN0000[39m: └ Completed
[94m➤[39m [90mYN0000[39m: ┌ Fetch step
[94m➤[39m [90mYN0000[39m: └ Completed
[94m➤[39m [90mYN0000[39m: ┌ Link step
[94m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN0007]8;;: │ [38;5;173mesbuild[39m[38;5;111m@[39m[38;5;111mnpm:0.27.0[39m must be built because it never has been before or the last one failed
[94m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN0007]8;;: │ [38;5;173munrs-resolver[39m[38;5;111m@[39m[38;5;111mnpm:1.11.1[39m must be built because it never has been before or the last one failed
[94m➤[39m [90mYN0000[39m: └ Completed in 0s 229ms
[93m➤[39m YN0000: · Done with warnings in 0s 520ms
finished yarnBerryConfigHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
[94m➤[39m YN0000: · [1mYarn 4.14.1[22m
[94m➤[39m [90mYN0000[39m: ┌ Resolution step
[94m➤[39m [90mYN0000[39m: └ Completed
[94m➤[39m [90mYN0000[39m: ┌ Post-resolution validation
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN0002]8;;: │ [38;5;173mprettier[39m[38;5;111m@[39m[38;5;111mworkspace:.[39m doesn't provide [38;5;166m@types/[39m[38;5;173mnode[39m ([38;5;111mpd5d66d[39m), requested by [38;5;173mknip[39m.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN0002]8;;: │ [38;5;173mprettier[39m[38;5;111m@[39m[38;5;111mworkspace:.[39m doesn't provide [38;5;173mrollup[39m ([38;5;111mpd38a67[39m), requested by [38;5;173mrollup-plugin-license[39m.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN0086]8;;: │ Some peer dependencies are incorrectly met by your project; run [38;5;111myarn explain peer-requirements <hash>[39m for details, where [38;5;111m<hash>[39m is the six-letter p-prefixed code.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN0086]8;;: │ Some peer dependencies are incorrectly met by dependencies; run [38;5;111myarn explain peer-requirements[39m for details.
[94m➤[39m [90mYN0000[39m: └ Completed
[94m➤[39m [90mYN0000[39m: ┌ Fetch step
[94m➤[39m [90mYN0000[39m: └ Completed
[94m➤[39m [90mYN0000[39m: ┌ Link step
[94m➤[39m [90mYN0000[39m: └ Completed
[93m➤[39m YN0000: · Done with warnings in 0s 454ms
[baseline-browser-mapping] The data in this module is over two months old.  To ensure accurate Baseline data, please update: `npm i baseline-browser-mapping@latest -D`
Browserslist: browsers data (caniuse-lite) is 8 months old. Please run:
  npx update-browserslist-db@latest
  Why you should do it regularly: https://github.com/browserslist/update-db#readme
[7m[1/3] Building package 'prettier'[27m
index.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 index.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 index.cjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 index.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
bin/prettier.cjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
internal/legacy-cli.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
internal/experimental-cli.mjs[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
internal/experimental-cli-worker.mjs[42m[30m   DONE  [39m[49m
doc.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 doc.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 doc.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
standalone.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 standalone.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 standalone.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/estree.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/estree.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/estree.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/babel.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/babel.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/babel.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/flow.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/flow.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/flow.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/typescript.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/typescript.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/typescript.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/acorn.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/acorn.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/acorn.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/meriyah.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/meriyah.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/meriyah.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/angular.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/angular.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/angular.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/postcss.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/postcss.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/postcss.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/graphql.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/graphql.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/graphql.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/markdown.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/markdown.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/markdown.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/glimmer.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/glimmer.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/glimmer.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/html.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/html.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/html.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
plugins/yaml.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/yaml.js[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 plugins/yaml.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
package.json[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
README.md[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
LICENSE[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
THIRD-PARTY-NOTICES.md[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
Build package 'prettier' success in 4.1s

[7m[2/3] Building package '@prettier/plugin-oxc'[27m
index.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 index.browser.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 index.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
package.json[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
README.md[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
LICENSE[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
THIRD-PARTY-NOTICES.md[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
Build package '@prettier/plugin-oxc' success in 282ms

[7m[3/3] Building package '@prettier/plugin-hermes'[27m
index.mjs[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
 index.d.ts[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
package.json[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
README.md[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
LICENSE[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
THIRD-PARTY-NOTICES.md[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[2m.[22m[42m[30m   DONE  [39m[49m
Build package '@prettier/plugin-hermes' success in 161ms
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/ycz9wqnvzv8pjma76z451g1y91bsfba9-prettier-3.8.3
shrinking /nix/store/ycz9wqnvzv8pjma76z451g1y91bsfba9-prettier-3.8.3/bin/.prettier-wrapped
shrinking /nix/store/ycz9wqnvzv8pjma76z451g1y91bsfba9-prettier-3.8.3/bin/prettier
checking for references to /build/ in /nix/store/ycz9wqnvzv8pjma76z451g1y91bsfba9-prettier-3.8.3...
patching script interpreter paths in /nix/store/ycz9wqnvzv8pjma76z451g1y91bsfba9-prettier-3.8.3
stripping (with command strip and flags -S -p) in  /nix/store/ycz9wqnvzv8pjma76z451g1y91bsfba9-prettier-3.8.3/lib /nix/store/ycz9wqnvzv8pjma76z451g1y91bsfba9-prettier-3.8.3/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 3.8.3 in the output of the command /nix/store/ycz9wqnvzv8pjma76z451g1y91bsfba9-prettier-3.8.3/bin/prettier --version
[error] Cannot find module 'prettier/doc'
[error] Require stack:
[error] - {{storeDir}}/lib/node_modules/prettier-plugin-jinja-template/lib/printer.js
[error] - {{storeDir}}/lib/node_modules/prettier-plugin-jinja-template/lib/index.js
Did not find version 3.8.3 in the output of the command /nix/store/ycz9wqnvzv8pjma76z451g1y91bsfba9-prettier-3.8.3/bin/prettier --help
[error] Cannot find module 'prettier/doc'
[error] Require stack:
[error] - {{storeDir}}/lib/node_modules/prettier-plugin-jinja-template/lib/printer.js
[error] - {{storeDir}}/lib/node_modules/prettier-plugin-jinja-template/lib/index.js
```
### Additional context

I was attempting to use prettier with prettier-plugin-jinja-template by adding the plugin like this:
```nix
# in treefmt-nix configuration...
prettier.package = pkgs.prettier.override { plugins = [ pkgs.prettier-plugin-jinja-template ]; };
```
This failed to build with this error:
```
prettier> Executing versionCheckPhase
prettier> Did not find version 3.8.3 in the output of the command /nix/store/ycz9wqnvzv8pjma76z451g1y91bsfba9-prettier-3.8.3/bin/prettier --version
prettier> [error] Cannot find module 'prettier/doc'
prettier> [error] Require stack:
prettier> [error] - {{storeDir}}/lib/node_modules/prettier-plugin-jinja-template/lib/printer.js
prettier> [error] - {{storeDir}}/lib/node_modules/prettier-plugin-jinja-template/lib/index.js
```
After looking into it, I discovered that prettier-plugin-jinja-template does not list prettier as a full dependency, only as a peer dependency. npm [is documented](https://docs.npmjs.com/cli/v11/configuring-npm/package-json#peerdependencies) to install peer dependencies, but that appears not to be happening. It's unclear to me if this is actually a problem with prettier or prettier-plugin-jinja-template or with buildNpmPackage. For the moment, I'm blaming prettier-plugin-jinja-template.

I have implemented a local workaround by modifying the `package.nix` for prettier, which you can see at https://github.com/gmacon/nixpkgs/commit/d110b8d47fc670763cb0c8af46bc22cf4a2b218f. I don't think that's the "right" fix however, so I haven't opened a merge request for it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0-28-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gmacon3/.config/nix/nix.conf:/etc/xdg/xdg-ubuntu-xorg/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wlpcwrjl0nk9c648fw267bafiwh9sllq-lix-2.95.2/share`
 - nixpkgs: `/home/gmacon3/.nix-defexpr/50-home-manager/nixpkgs`

### Notify maintainers

@koibtw

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545304
