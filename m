From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: unpin nodejs_22
Date: Fri, 20 Nov 2026 11:32:07 +0000
Message-ID: <590715.r5992004014@nixpkgs.nixlore.dev>
In-Reply-To: <590715@nixpkgs.nixlore.dev>
References: <590715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590715#pullrequestreview-5992004014
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux build failure is real and also happening on hydra: https://hydra.nixos.org/job/nixos/unstable/nixpkgs.meshcentral.aarch64-linux

This is the log output from the community builder when building this PR:
```
node_modules/aedes/benchmarks/bombingQoS1.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/pl77fywj3l09rzgsssy5drc52lpk9n0d-nodejs-24.22.2/bin/node"
node_modules/aedes/benchmarks/throughputCounter.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/pl77fywj3l09rzgsssy5drc52lpk9n0d-nodejs-24.22.2/bin/node"
node_modules/aedes/benchmarks/throughputCounterQoS1.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/pl77fywj3l09rzgsssy5drc52lpk9n0d-nodejs-24.22.2/bin/node"
node_modules/node-environment-flags/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/pl77fywj3l09rzgsssy5drc52lpk9n0d-nodejs-24.22.2/bin/node"
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm error code 1
npm error path /build/source/node_modules/utf-8-validate
npm error command failed
npm error command sh -c node-gyp-build
npm error gyp info it worked if it ends with ok
npm error gyp info using node-gyp@8.4.1
npm error gyp info using node@24.22.2 | linux | arm64
npm error (node:1235) [DEP0060] DeprecationWarning: The `util._extend` API is deprecated. Please use Object.assign() instead.
npm error (Use `node --trace-deprecation ...` to show where the warning was created)
npm error gyp info find Python using Python version 3.14.10 found at "/nix/store/9zyabiswyisqky2gd1d3z1ig5rm7dd94-python3-3.14.10/bin/python3"
npm error gyp info spawn /nix/store/9zyabiswyisqky2gd1d3z1ig5rm7dd94-python3-3.14.10/bin/python3
npm error gyp info spawn args [
npm error gyp info spawn args   '/build/source/node_modules/node-gyp/gyp/gyp_main.py',
npm error gyp info spawn args   'binding.gyp',
npm error gyp info spawn args   '-f',
npm error gyp info spawn args   'make',
npm error gyp info spawn args   '-I',
npm error gyp info spawn args   '/build/source/node_modules/utf-8-validate/build/config.gypi',
npm error gyp info spawn args   '-I',
npm error gyp info spawn args   '/build/source/node_modules/node-gyp/addon.gypi',
npm error gyp info spawn args   '-I',
npm error gyp info spawn args   '/nix/store/l4760whr5jy2sk57fk7nj0bcz8b0zb2l-nodejs-24.22.2-source/include/node/common.gypi',
npm error gyp info spawn args   '-Dlibrary=shared_library',
npm error gyp info spawn args   '-Dvisibility=default',
npm error gyp info spawn args   '-Dnode_root_dir=/nix/store/l4760whr5jy2sk57fk7nj0bcz8b0zb2l-nodejs-24.22.2-source',
npm error gyp info spawn args   '-Dnode_gyp_dir=/build/source/node_modules/node-gyp',
npm error gyp info spawn args   '-Dnode_lib_file=/nix/store/l4760whr5jy2sk57fk7nj0bcz8b0zb2l-nodejs-24.22.2-source/$(Configuration)/node.lib',
npm error gyp info spawn args   '-Dmodule_root_dir=/build/source/node_modules/utf-8-validate',
npm error gyp info spawn args   '-Dnode_engine=v8',
npm error gyp info spawn args   '--depth=.',
npm error gyp info spawn args   '--no-parallel',
npm error gyp info spawn args   '--generator-output',
npm error gyp info spawn args   'build',
npm error gyp info spawn args   '-Goutput_dir=.'
npm error gyp info spawn args ]
npm error Traceback (most recent call last):
npm error   File "/build/source/node_modules/node-gyp/gyp/gyp_main.py", line 42, in <module>
npm error     import gyp  # noqa: E402
npm error     ^^^^^^^^^^
npm error   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 9, in <module>
npm error     import gyp.input
npm error   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/input.py", line 19, in <module>
npm error     from distutils.version import StrictVersion
npm error ModuleNotFoundError: No module named 'distutils'
npm error gyp ERR! configure error 
npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
npm error gyp ERR! stack     at ChildProcess.onCpExit (/build/source/node_modules/node-gyp/lib/configure.js:259:16)
npm error gyp ERR! stack     at ChildProcess.emit (node:events:514:28)
npm error gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:324:12)
npm error gyp ERR! System Linux 6.18.64
npm error gyp ERR! command "/nix/store/ycwb9dbr67z9y7wdzm73bgjs4gsq8kb6-nodejs-slim-24.22.2/bin/node" "/build/source/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /build/source/node_modules/utf-8-validate
npm error gyp ERR! node -v v24.22.2
npm error gyp ERR! node-gyp -v v8.4.1
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/bjf0h45jvmcckg5cshx94j2wlssrdypv-meshcentral-1.3.1-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
It would be good to either fix whatever is happening or at least mark it as broken for that platform.
