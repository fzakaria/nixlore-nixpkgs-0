From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: fix darwin build, drop node-pty
Date: Fri, 29 Aug 2025 13:24:29 +0000
Message-ID: <438157.c3237033785@nixpkgs.nixlore.dev>
In-Reply-To: <438157@nixpkgs.nixlore.dev>
References: <438157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438157#issuecomment-3237033785
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for opening new PR with changes.
I tested with `nixpkgs-review pr 438157`, and it failed with the logs below (`aarch64-darwin`):
```sh
npm error code 1
npm error path /private/tmp/nix-build-gemini-cli-0.2.1.drv-0/source/node_modules/node-pty
npm error command failed
npm error command sh -c node-gyp rebuild
npm error make: Entering directory '/private/tmp/nix-build-gemini-cli-0.2.1.drv-0/source/node_modules/node-pty/build'
npm error   CXX(target) Release/obj.target/pty/src/unix/pty.o
npm error make: Leaving directory '/private/tmp/nix-build-gemini-cli-0.2.1.drv-0/source/node_modules/node-pty/build'
npm error gyp info it worked if it ends with ok
npm error gyp info using node-gyp@10.1.0
npm error gyp info using node@20.19.4 | darwin | arm64
npm error gyp info find Python using Python version 3.13.6 found at "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/bin/python3"
npm error gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/include/node/config.gypi'
npm error gyp info spawn /nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/bin/python3
npm error gyp info spawn args [
npm error gyp info spawn args '/nix/store/h498bf8iiv260ysmfslql4b1p8v3jvk2-nodejs-20.19.4/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
npm error gyp info spawn args 'binding.gyp',
npm error gyp info spawn args '-f',
npm error gyp info spawn args 'make',
npm error gyp info spawn args '-I',
npm error gyp info spawn args '/private/tmp/nix-build-gemini-cli-0.2.1.drv-0/source/node_modules/node-pty/build/config.gypi',
npm error gyp info spawn args '-I',
npm error gyp info spawn args '/nix/store/h498bf8iiv260ysmfslql4b1p8v3jvk2-nodejs-20.19.4/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
npm error gyp info spawn args '-I',
npm error gyp info spawn args '/nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/common.gypi',
npm error gyp info spawn args '-Dlibrary=shared_library',
npm error gyp info spawn args '-Dvisibility=default',
npm error gyp info spawn args '-Dnode_root_dir=/nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source',
npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/h498bf8iiv260ysmfslql4b1p8v3jvk2-nodejs-20.19.4/lib/node_modules/npm/node_modules/node-gyp',
npm error gyp info spawn args '-Dnode_lib_file=/nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/$(Configuration)/node.lib',
npm error gyp info spawn args '-Dmodule_root_dir=/private/tmp/nix-build-gemini-cli-0.2.1.drv-0/source/node_modules/node-pty',
npm error gyp info spawn args '-Dnode_engine=v8',
npm error gyp info spawn args '--depth=.',
npm error gyp info spawn args '--no-parallel',
npm error gyp info spawn args '--generator-output',
npm error gyp info spawn args 'build',
npm error gyp info spawn args '-Goutput_dir=.'
npm error gyp info spawn args ]
npm error gyp info spawn make
npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
npm error ../src/unix/pty.cc:412:13: error: use of undeclared identifier 'openpty'
npm error   412 |   int ret = openpty(&master, &slave, nullptr, NULL, static_cast<winsize*>(&winp));
npm error       |             ^
npm error ../src/unix/pty.cc:535:28: warning: missing field 'filter' initializer [-Wmissing-field-initializers]
npm error   535 |   struct kevent change = {0};
npm error       |                            ^
npm error ../src/unix/pty.cc:555:29: warning: missing field 'filter' initializer [-Wmissing-field-initializers]
npm error   555 |     struct kevent event = {0};
npm error       |                             ^
npm error ../src/unix/pty.cc:826:1: warning: cast from 'void (*)(Nan::ADDON_REGISTER_FUNCTION_ARGS_TYPE)' (aka 'void (*)(Local<v8::Object>)') to 'node::addon_register_func' (aka 'void (*)(v8::Local<v8::Object>, v8::Local<v8::Value>, void *)') converts to incompatible funct>
npm error   826 | NODE_MODULE(pty, init)
npm error       | ^~~~~~~~~~~~~~~~~~~~~~
npm error /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/src/node.h:1261:3: note: expanded from macro 'NODE_MODULE'
npm error  1261 |   NODE_MODULE_X(modname, regfunc, NULL, 0)  // NOLINT (readability/null_usage)
npm error       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/src/node.h:1227:7: note: expanded from macro 'NODE_MODULE_X'
npm error  1227 |       (node::addon_register_func) (regfunc),                          \
npm error       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error In file included from ../src/unix/pty.cc:20:
npm error In file included from ../../nan/nan.h:62:
npm error In file included from /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/src/node.h:73:
npm error In file included from /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/deps/v8/include/v8.h:24:
npm error In file included from /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/deps/v8/include/v8-array-buffer.h:13:
npm error In file included from /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/deps/v8/include/v8-object.h:10:
npm error /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/deps/v8/include/v8-persistent-handle.h:526:37: warning: cast from 'typename WeakCallbackInfo<ObjectWrap>::Callback' (aka 'void (*)(const WeakCallbackInfo<ObjectWrap> &)') to 'Callback' (aka 'void (>
npm error   526 |                          parameter, reinterpret_cast<Callback>(callback), type);
npm error       |                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/src/node_object_wrap.h:85:18: note: in instantiation of function template specialization 'v8::PersistentBase<v8::Object>::SetWeak<node::ObjectWrap>' requested here
npm error    85 |     persistent().SetWeak(this, WeakCallback, v8::WeakCallbackType::kParameter);
npm error       |                  ^
npm error In file included from ../src/unix/pty.cc:20:
npm error In file included from ../../nan/nan.h:62:
npm error In file included from /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/src/node.h:73:
npm error In file included from /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/deps/v8/include/v8.h:24:
npm error In file included from /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/deps/v8/include/v8-array-buffer.h:13:
npm error In file included from /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/deps/v8/include/v8-object.h:10:
npm error /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/deps/v8/include/v8-persistent-handle.h:526:37: warning: cast from 'typename WeakCallbackInfo<ObjectWrap>::Callback' (aka 'void (*)(const WeakCallbackInfo<ObjectWrap> &)') to 'Callback' (aka 'void (>
npm error   526 |                          parameter, reinterpret_cast<Callback>(callback), type);
npm error       |                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error ../../nan/nan_object_wrap.h:64:50: note: in instantiation of function template specialization 'v8::PersistentBase<v8::Object>::SetWeak<Nan::ObjectWrap>' requested here
npm error    64 |     persistent().v8::PersistentBase<v8::Object>::SetWeak(
npm error       |                                                  ^
npm error 5 warnings and 1 error generated.
npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/h498bf8iiv260ysmfslql4b1p8v3jvk2-nodejs-20.19.4/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:209:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command "/nix/store/h498bf8iiv260ysmfslql4b1p8v3jvk2-nodejs-20.19.4/bin/node" "/nix/store/h498bf8iiv260ysmfslql4b1p8v3jvk2-nodejs-20.19.4/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /private/tmp/nix-build-gemini-cli-0.2.1.drv-0/source/node_modules/node-pty
npm error gyp ERR! node -v v20.19.4
npm error gyp ERR! node-gyp -v v10.1.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/x2s3kkjp3jfmqzbhh776zbqp7nvsdvyd-gemini-cli-0.2.1-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
