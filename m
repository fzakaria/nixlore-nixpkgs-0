From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Wed, 01 Jul 2026 06:29:34 +0000
Message-ID: <442904.c4850921402@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-4850921402
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also got the following error when trying to build portmaster-ui from your branch:
```
portmaster-ui> npm error code 1
portmaster-ui> npm error path /build/source/desktop/angular/node_modules/nice-napi
portmaster-ui> npm error command failed
portmaster-ui> npm error command sh -c node-gyp-build
portmaster-ui> npm error gyp info it worked if it ends with ok
portmaster-ui> npm error gyp info using node-gyp@9.4.1
portmaster-ui> npm error gyp info using node@24.15.0 | linux | arm64
portmaster-ui> npm error (node:1724) [DEP0060] DeprecationWarning: The `util._extend` API is deprecated. Please us
e Object.assign() instead.
portmaster-ui> npm error (Use `node --trace-deprecation ...` to show where the warning was created)
portmaster-ui> npm error gyp info find Python using Python version 3.13.13 found at "/nix/store/lqn6mbgzzdrqq2qkwd
dcmxj9z6amdd86-python3-3.13.13/bin/python3"
portmaster-ui> npm error gyp info spawn /nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3
portmaster-ui> npm error gyp info spawn args [
portmaster-ui> npm error gyp info spawn args   '/build/source/desktop/angular/node_modules/node-gyp/gyp/gyp_main.p
y',
portmaster-ui> npm error gyp info spawn args   'binding.gyp',
portmaster-ui> npm error gyp info spawn args   '-f',
portmaster-ui> npm error gyp info spawn args   'make',
portmaster-ui> npm error gyp info spawn args   '-I',
portmaster-ui> npm error gyp info spawn args   '/build/source/desktop/angular/node_modules/nice-napi/build/config.
gypi',
portmaster-ui> npm error gyp info spawn args   '-I',
portmaster-ui> npm error gyp info spawn args   '/build/source/desktop/angular/node_modules/node-gyp/addon.gypi',
portmaster-ui> npm error gyp info spawn args   '-I',
portmaster-ui> npm error gyp info spawn args   '/nix/store/qnci2pqpzhgcmx8p4bsia7dx9021drf1-nodejs-24.15.0-source/
include/node/common.gypi',
portmaster-ui> npm error gyp info spawn args   '-Dlibrary=shared_library',
portmaster-ui> npm error gyp info spawn args   '-Dvisibility=default',
portmaster-ui> npm error gyp info spawn args   '-Dnode_root_dir=/nix/store/qnci2pqpzhgcmx8p4bsia7dx9021drf1-nodejs
-24.15.0-source',
portmaster-ui> npm error gyp info spawn args   '-Dnode_gyp_dir=/build/source/desktop/angular/node_modules/node-gyp
',
portmaster-ui> npm error gyp info spawn args   '-Dnode_lib_file=/nix/store/qnci2pqpzhgcmx8p4bsia7dx9021drf1-nodejs
-24.15.0-source/$(Configuration)/node.lib',
portmaster-ui> npm error gyp info spawn args   '-Dmodule_root_dir=/build/source/desktop/angular/node_modules/nice-
napi',
portmaster-ui> npm error gyp info spawn args   '-Dnode_engine=v8',
portmaster-ui> npm error gyp info spawn args   '--depth=.',
portmaster-ui> npm error gyp info spawn args   '--no-parallel',
portmaster-ui> npm error gyp info spawn args   '--generator-output',
portmaster-ui> npm error gyp info spawn args   'build',
portmaster-ui> npm error gyp info spawn args   '-Goutput_dir=.'
portmaster-ui> npm error gyp info spawn args ]
portmaster-ui> npm error Traceback (most recent call last):
portmaster-ui> npm error   File "/build/source/desktop/angular/node_modules/node-gyp/gyp/gyp_main.py", line 42, in
 <module>
portmaster-ui> npm error     import gyp  # noqa: E402
portmaster-ui> npm error     ^^^^^^^^^^
portmaster-ui> npm error   File "/build/source/desktop/angular/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", l
ine 9, in <module>
portmaster-ui> npm error     import gyp.input
portmaster-ui> npm error   File "/build/source/desktop/angular/node_modules/node-gyp/gyp/pylib/gyp/input.py", line
 19, in <module>
portmaster-ui> npm error     from distutils.version import StrictVersion
portmaster-ui> npm error ModuleNotFoundError: No module named 'distutils'
portmaster-ui> npm error gyp ERR! configure error 
portmaster-ui> npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
portmaster-ui> npm error gyp ERR! stack     at ChildProcess.onCpExit (/build/source/desktop/angular/node_modules/n
ode-gyp/lib/configure.js:325:16)
portmaster-ui> npm error gyp ERR! stack     at ChildProcess.emit (node:events:509:28)
portmaster-ui> npm error gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:295:12)
portmaster-ui> npm error gyp ERR! System Linux 7.0.10
portmaster-ui> npm error gyp ERR! command "/nix/store/2qxdj2gxwckn22v4h78v1ijr4m6swfmj-nodejs-slim-24.15.0/bin/nod
e" "/build/source/desktop/angular/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
portmaster-ui> npm error gyp ERR! cwd /build/source/desktop/angular/node_modules/nice-napi
portmaster-ui> npm error gyp ERR! node -v v24.15.0
portmaster-ui> npm error gyp ERR! node-gyp -v v9.4.1
portmaster-ui> npm error gyp ERR! not ok
portmaster-ui> npm error Log files were not written due to an error writing to the directory: /nix/store/ng13chp56
yis8rbgq8xnvdqasghxqgi9-portmaster-ui-2.1.19-npm-deps/_logs
portmaster-ui> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
while trying to write a PR myself (which was before I found yours) I also got this issue and found online that the solution is to add `python313Packages.setuptools` as a dependency (`gyp` is a python program, the package using it here is `node-gyp-build`) - I have no clue how to add it here to an npm package, in which I couldn't find where python was added as a dependency, hopefully you'll have better luck with this one :3
