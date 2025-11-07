From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.@webassemblyjs/*: repackage or drop
Date: Fri, 07 Nov 2025 07:13:46 +0000
Message-ID: <459325.c3501061703@nixpkgs.nixlore.dev>
In-Reply-To: <459325@nixpkgs.nixlore.dev>
References: <459325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459325#issuecomment-3501061703
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like darwin builds are failing:

## `nixpkgs-review` result for [#459325](https://github.com/NixOS/nixpkgs/pull/459325)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459325`
Commit: [`eecc4a158ac4c882c21d96d2b08fcdb94a8f1389`](https://github.com/NixOS/nixpkgs/commit/eecc4a158ac4c882c21d96d2b08fcdb94a8f1389) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eecc4a158ac4c882c21d96d2b08fcdb94a8f1389..pull/459325/head))
Merge: [`8f8266db3afa4756c22f28a2c9a26311af7e8ebc`](https://github.com/NixOS/nixpkgs/commit/8f8266db3afa4756c22f28a2c9a26311af7e8ebc)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/19160781287

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl

---

Error logs: `x86_64-darwin`

wasm-text-gen
<pre>node_modules/uuid/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/color-support/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/portfinder/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/conventional-recommended-bump/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/open/vendor/xdg-open: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/r48xc0431lrq2xaxnwq6f0iwd88373cy-bash-5.3p3/bin/sh&quot;
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 2 minutes 17 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
$ make build
WITH_TRACE=0 ./scripts/build.sh
\|packages/ast/src/types/nodes.jspackages/ast/src/types/nodes.js 217ms
\\packages/ast/src/nodes.jspackages/ast/src/nodes.js 564ms
\$ [ -f ./test/fuzzing/parse.out ] || gcc ./test/fuzzing/parse.c -o ./test/fuzzing/parse.out -lm -Wall</pre>

wast-refmt
<pre>node_modules/uuid/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/color-support/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/portfinder/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/conventional-recommended-bump/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/open/vendor/xdg-open: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/r48xc0431lrq2xaxnwq6f0iwd88373cy-bash-5.3p3/bin/sh&quot;
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 2 minutes 18 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
$ make build
WITH_TRACE=0 ./scripts/build.sh
\packages/ast/src/types/nodes.jspackages/ast/src/types/nodes.js 156ms
\\packages/ast/src/nodes.jspackages/ast/src/nodes.js 588ms
\</pre>

webassemblyjs-cli
<pre>node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 2 minutes 15 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
$ make build
WITH_TRACE=0 ./scripts/build.sh
\packages/ast/src/types/nodes.jspackages/ast/src/types/nodes.js 208ms
\\packages/ast/src/nodes.jspackages/ast/src/nodes.js 372ms
\$ [ -f ./test/fuzzing/parse.out ] || gcc ./test/fuzzing/parse.c -o ./test/fuzzing/parse.out -lm -Wall
/bin/sh: gcc: command not found
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
make: *** [Makefile:32: build] Error 127
error Command failed with exit code 2.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

webassemblyjs-repl
<pre>node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 1 minutes 9 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
$ make build
WITH_TRACE=0 ./scripts/build.sh
\packages/ast/src/types/nodes.jspackages/ast/src/types/nodes.js 126ms
\\packages/ast/src/nodes.jspackages/ast/src/nodes.js 347ms
\$ [ -f ./test/fuzzing/parse.out ] || gcc ./test/fuzzing/parse.c -o ./test/fuzzing/parse.out -lm -Wall
/bin/sh: gcc: command not found
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
make: *** [Makefile:32: build] Error 127
error Command failed with exit code 2.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl

---

Error logs: `aarch64-darwin`

wasm-text-gen
<pre>node_modules/uuid/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/color-support/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/portfinder/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/conventional-recommended-bump/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/open/vendor/xdg-open: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 1 minutes 18 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
$ make build
WITH_TRACE=0 ./scripts/build.sh
\packages/ast/src/types/nodes.jspackages/ast/src/types/nodes.js 203ms
\\packages/ast/src/nodes.jspackages/ast/src/nodes.js 374ms
\</pre>

wast-refmt
<pre>node_modules/uuid/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/color-support/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/portfinder/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/conventional-recommended-bump/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/open/vendor/xdg-open: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 1 minutes 18 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
$ make build
WITH_TRACE=0 ./scripts/build.sh
\packages/ast/src/types/nodes.jspackages/ast/src/types/nodes.js 281ms
\\packages/ast/src/nodes.jspackages/ast/src/nodes.js 471ms
\</pre>

webassemblyjs-cli
<pre>node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 1 minutes 18 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
$ make build
WITH_TRACE=0 ./scripts/build.sh
\packages/ast/src/types/nodes.jspackages/ast/src/types/nodes.js 169ms
\\packages/ast/src/nodes.jspackages/ast/src/nodes.js 311ms
\$ [ -f ./test/fuzzing/parse.out ] || gcc ./test/fuzzing/parse.c -o ./test/fuzzing/parse.out -lm -Wall
/bin/sh: gcc: command not found
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
make: *** [Makefile:32: build] Error 127
error Command failed with exit code 2.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

webassemblyjs-repl
<pre>node_modules/open/vendor/xdg-open: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
$ make build
WITH_TRACE=0 ./scripts/build.sh
\packages/ast/src/types/nodes.jspackages/ast/src/types/nodes.js 48ms
\packages/ast/src/nodes.jspackages/ast/src/nodes.js 111ms
\$ [ -f ./test/fuzzing/parse.out ] || gcc ./test/fuzzing/parse.c -o ./test/fuzzing/parse.out -lm -Wall
/bin/sh: gcc: command not found
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
make: *** [Makefile:32: build] Error 127
error Command failed with exit code 2.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
