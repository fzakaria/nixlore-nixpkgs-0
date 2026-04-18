From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix mentions for nodejs.python
Date: Sat, 18 Apr 2026 20:32:07 +0000
Message-ID: <505334.c4274514313@nixpkgs.nixlore.dev>
In-Reply-To: <505334@nixpkgs.nixlore.dev>
References: <505334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505334#issuecomment-4274514313
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `firefly-iii`, `gancio` and `redisinsight` on at least `x86_64-linux`, all due to

~~~
/nix/store/gvq9hvvnmkvrk27mba0jjjppj068z55x-stdenv-linux/setup: line 1777: npm: command not found
~~~

This should not have been merged.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505334`
Commit: `201ccf894a7665098b49d031503ec7d1a79251ba`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- rstudio
- rstudioWrapper

  :x: 3 packages failed to build:

- firefly-iii
- gancio
- redisinsight

  :white_check_mark: 6 packages built:

- cherry-studio
- firefly-iii-data-importer
- koodo-reader
- rstudio-server
- rstudioServerWrapper
- smtp4dev

---

Error logs: `x86_64-linux`

firefly-iii
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/gs049rmgl5fwdhbrh3mx550adshb9152-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/697p4bjrw1xwl7gw93rqk01pkxcflyhy-firefly-iii-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/697p4bjrw1xwl7gw93rqk01pkxcflyhy-firefly-iii-npm-deps
Installing dependencies
/nix/store/p93bdkkxs3r03jrgqhxcqdriszn1sq1l-npm-config-hook/nix-support/setup-hook: line 125: npm: command not found

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

gancio
<pre>node_modules/ua-parser-js/script/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from &quot;#! /usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/unicode/generate.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/update-browserslist-db/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/uuid/dist/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/vue-eslint-parser/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/vue-loader/node_modules/json5/lib/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/vue-style-loader/node_modules/json5/lib/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/webpack-bundle-analyzer/lib/bin/analyzer.js: interpreter directive changed from &quot;#! /usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/webpack/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/webpack/node_modules/json5/lib/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/webpack/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/webpack/bin/webpack.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/webpack-cli/bin/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b7l2gabdzzp7cnizz14y99bw00hm67ky-nodejs-slim-22.22.2/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 48 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
/nix/store/gvq9hvvnmkvrk27mba0jjjppj068z55x-stdenv-linux/setup: line 259: npm: command not found</pre>

redisinsight
<pre>node_modules/ts-node/dist/bin-transpile.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/ts-node/dist/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/tsconfig-paths/node_modules/json5/lib/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/typeorm/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/typeorm/node_modules/uuid/dist/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/typeorm/browser/cli-ts-node-esm.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/typeorm/browser/cli-ts-node-commonjs.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/typeorm/cli-ts-node-commonjs.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/typeorm/cli-ts-node-esm.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/typeorm/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/typescript/bin/tsc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/typescript/bin/tsserver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/update-browserslist-db/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/uuid/dist/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/webpack/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/webpack/bin/webpack.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
node_modules/yaml/bin.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/b6zafi0xddw1s6nsx1gmsrxrw00yr8h6-nodejs-slim-20.20.2/bin/node&quot;
finished yarnConfigHook
/nix/store/gvq9hvvnmkvrk27mba0jjjppj068z55x-stdenv-linux/setup: line 1777: npm: command not found</pre>
