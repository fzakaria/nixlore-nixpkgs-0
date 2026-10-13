From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Tue, 13 Oct 2026 07:18:47 +0000
Message-ID: <561246.c6140417573@nixpkgs.nixlore.dev>
In-Reply-To: <561246@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#issuecomment-6140417573
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm scanning the logs now, but it seems that npm cannot find a Python instance.
Relevant logs:
```
  cleanuparr> node_modules/pbf/bin/pbf: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/encoding-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/cat-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/encode-object-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/encode-object-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/encode-string-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/encode-string-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/encoding-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/cat-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/run-tests: interpreter directive changed from "#!/bin/bash" to "/nix/store/mwhkh9l5j5z6mkk83k22rjhx6lxgqh85-bash-5.3p15/bin/bash"
  cleanuparr> node_modules/rw/test/wc-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/wc-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/write-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rw/test/write-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/sass/sass.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/tldts/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/vitest/vitest.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/why-is-node-running/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/d3-dsv/bin/dsv2dsv.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/d3-dsv/bin/dsv2json.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/d3-dsv/bin/json2dsv.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/topojson-client/bin/topo2geo: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/topojson-client/bin/topomerge: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/topojson-client/bin/topoquantize: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/0fs2kww3psq9fb1m5jyk3lk231dqcdm1-nodejs-26.11.1/bin/node"
  cleanuparr> npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  cleanuparr> npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  cleanuparr> npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  cleanuparr> npm error code 1
  cleanuparr> npm error path /build/source/code/frontend/node_modules/msgpackr-extract
  cleanuparr> npm error command failed
  cleanuparr> npm error command sh -c node-gyp-build-optional-packages
  cleanuparr> npm error node:internal/errors:547
  cleanuparr> npm error       throw error;
  cleanuparr> npm error       ^
  cleanuparr> npm error
  cleanuparr> npm error TypeError [ERR_INVALID_ARG_TYPE]: The "id" argument must be of type string. Received undefined
  cleanuparr> npm error     at Module.require (node:internal/modules/cjs/loader:1706:3)
  cleanuparr> npm error     at require (node:internal/modules/helpers:318:16)
  cleanuparr> npm error     at load (/build/source/code/frontend/node_modules/node-gyp-build-optional-packages/node-gyp-build.js:28:10)
  cleanuparr> npm error     at Object.<anonymous> (/build/source/code/frontend/node_modules/node-gyp-build-optional-packages/build-test.js:19:19)
  cleanuparr> npm error     at Module._compile (node:internal/modules/cjs/loader:1968:14)
  cleanuparr> npm error     at Object..js (node:internal/modules/cjs/loader:2108:10)
  cleanuparr> npm error     at Module.load (node:internal/modules/cjs/loader:1690:32)
  cleanuparr> npm error     at Module._load (node:internal/modules/cjs/loader:1480:12)
  cleanuparr> npm error     at wrapModuleLoad (node:internal/modules/cjs/loader:261:19)
  cleanuparr> npm error     at Module.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:171:5) {
  cleanuparr> npm error   code: 'ERR_INVALID_ARG_TYPE'
  cleanuparr> npm error }
  cleanuparr> npm error
  cleanuparr> npm error Node.js v26.11.1
  cleanuparr> npm error
  cleanuparr> npm error The failure above indicates the primary issue with the native builds which are included for all major platforms. Will now attempt to build the package locally in case this can be resolved by re-compiling.
  cleanuparr> npm error gyp info it worked if it ends with ok
  cleanuparr> npm error gyp info using node-gyp@12.4.0
  cleanuparr> npm error gyp info using node@26.11.1 | linux | arm64
  cleanuparr> npm error gyp ERR! find Python
  cleanuparr> npm error gyp ERR! find Python --python was not set on the command line
  cleanuparr> npm error gyp ERR! find Python Python is not set from environment variable PYTHON
  cleanuparr> npm error gyp ERR! find Python checking if "python3" can be used
  cleanuparr> npm error gyp ERR! find Python - executable path is ""
  cleanuparr> npm error gyp ERR! find Python - "" could not be run
  cleanuparr> npm error gyp ERR! find Python checking if "python" can be used
  cleanuparr> npm error gyp ERR! find Python - executable path is ""
  cleanuparr> npm error gyp ERR! find Python - "" could not be run
  cleanuparr> npm error gyp ERR! find Python
  cleanuparr> npm error gyp ERR! find Python **********************************************************
  cleanuparr> npm error gyp ERR! find Python You need to install the latest version of Python.
  cleanuparr> npm error gyp ERR! find Python Node-gyp should be able to find and use Python. If not,
  cleanuparr> npm error gyp ERR! find Python you can try one of the following options:
  cleanuparr> npm error gyp ERR! find Python - Use the switch --python="/path/to/pythonexecutable"
  cleanuparr> npm error gyp ERR! find Python (accepted by both node-gyp and npm)
  cleanuparr> npm error gyp ERR! find Python - Set the environment variable PYTHON
  cleanuparr> npm error gyp ERR! find Python For more information consult the documentation at:
  cleanuparr> npm error gyp ERR! find Python https://github.com/nodejs/node-gyp#installation
  cleanuparr> npm error gyp ERR! find Python **********************************************************
  cleanuparr> npm error gyp ERR! find Python
  cleanuparr> npm error gyp ERR! configure error
  cleanuparr> npm error gyp ERR! stack Error: Could not find any Python installation to use
  cleanuparr> npm error gyp ERR! stack at PythonFinder.fail (/build/source/code/frontend/node_modules/node-gyp/lib/find-python.js:300:11)
  cleanuparr> npm error gyp ERR! stack at PythonFinder.findPython (/build/source/code/frontend/node_modules/node-gyp/lib/find-python.js:160:17)
  cleanuparr> npm error gyp ERR! stack at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
  cleanuparr> npm error gyp ERR! stack at async configure (/build/source/code/frontend/node_modules/node-gyp/lib/configure.js:27:18)
  cleanuparr> npm error gyp ERR! stack at async run (/build/source/code/frontend/node_modules/node-gyp/bin/node-gyp.js:81:18)
  cleanuparr> npm error gyp ERR! System Linux 6.17.0-1022-azure
  cleanuparr> npm error gyp ERR! command "/nix/store/7wfg35fa6pwqq9lsqn1plh3k567ji12i-nodejs-slim-26.11.1/bin/node" "/build/source/code/frontend/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
  cleanuparr> npm error gyp ERR! cwd /build/source/code/frontend/node_modules/msgpackr-extract
  cleanuparr> npm error gyp ERR! node -v v26.11.1
  cleanuparr> npm error gyp ERR! node-gyp -v v12.4.0
  cleanuparr> npm error gyp ERR! $npm_package_name msgpackr-extract
  cleanuparr> npm error gyp ERR! $npm_package_version 3.0.4
  cleanuparr> npm error gyp ERR! not ok
  cleanuparr> npm error Log files were not written due to an error writing to the directory: /nix/store/bpc0m479siav9qinhifla5hj19628i3r-cleanuparr-npm-deps/_logs
  cleanuparr> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
  error: Cannot build '/nix/store/nmy54i48i8a73dis3ldd4y9grkl9gj94-cleanuparr-2.10.5.drv'.
         Reason: builder failed with exit code 1.
         Output paths:
           /nix/store/ar3v38qv0piaqnsi9afc031bphsharhh-cleanuparr-2.10.5
         Last 25 log lines:
         > npm error gyp ERR! find Python you can try one of the following options:
         > npm error gyp ERR! find Python - Use the switch --python="/path/to/pythonexecutable"
         > npm error gyp ERR! find Python (accepted by both node-gyp and npm)
         > npm error gyp ERR! find Python - Set the environment variable PYTHON
         > npm error gyp ERR! find Python For more information consult the documentation at:
         > npm error gyp ERR! find Python https://github.com/nodejs/node-gyp#installation
         > npm error gyp ERR! find Python **********************************************************
         > npm error gyp ERR! find Python
         > npm error gyp ERR! configure error
         > npm error gyp ERR! stack Error: Could not find any Python installation to use
         > npm error gyp ERR! stack at PythonFinder.fail (/build/source/code/frontend/node_modules/node-gyp/lib/find-python.js:300:11)
         > npm error gyp ERR! stack at PythonFinder.findPython (/build/source/code/frontend/node_modules/node-gyp/lib/find-python.js:160:17)
         > npm error gyp ERR! stack at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
         > npm error gyp ERR! stack at async configure (/build/source/code/frontend/node_modules/node-gyp/lib/configure.js:27:18)
         > npm error gyp ERR! stack at async run (/build/source/code/frontend/node_modules/node-gyp/bin/node-gyp.js:81:18)
         > npm error gyp ERR! System Linux 6.17.0-1022-azure
         > npm error gyp ERR! command "/nix/store/7wfg35fa6pwqq9lsqn1plh3k567ji12i-nodejs-slim-26.11.1/bin/node" "/build/source/code/frontend/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
         > npm error gyp ERR! cwd /build/source/code/frontend/node_modules/msgpackr-extract
         > npm error gyp ERR! node -v v26.11.1
         > npm error gyp ERR! node-gyp -v v12.4.0
         > npm error gyp ERR! $npm_package_name msgpackr-extract
         > npm error gyp ERR! $npm_package_version 3.0.4
         > npm error gyp ERR! not ok
         > npm error Log files were not written due to an error writing to the directory: /nix/store/bpc0m479siav9qinhifla5hj19628i3r-cleanuparr-npm-deps/_logs
         > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
         For full logs, run:
           nix log /nix/store/nmy54i48i8a73dis3ldd4y9grkl9gj94-cleanuparr-2.10.5.drv
  1 package failed to build:
  cleanuparr
 
```
