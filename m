From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.2.1 -> 0.2.2
Date: Fri, 29 Aug 2025 06:22:12 +0000
Message-ID: <438138.c3235867835@nixpkgs.nixlore.dev>
In-Reply-To: <438138@nixpkgs.nixlore.dev>
References: <438138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438138#issuecomment-3235867835
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @khaneliman could please check if it builds on darwin?

There still getting errors building the package, and it seems to be because the new `node-pty` dependency in 0.2.x requires the `node-gyp` dependency, and building `node-pty` with `node-gyp` fails.
```sh
error: builder for '/nix/store/p7hl3ajmn9mnsqkh2ipkxyxm1405g2jj-gemini-cli-0.2.2.drv' failed with exit code 1;
       last 25 log lines:
       > npm error In file included from ../src/unix/pty.cc:20:
       > npm error In file included from ../../nan/nan.h:62:
       > npm error In file included from /nix/store/cpgkhs4w40l3mj8pqjrl0w9sy7c01y0a-nodejs-22.18.0-source/src/node.h:74:
       > npm error In file included from /nix/store/cpgkhs4w40l3mj8pqjrl0w9sy7c01y0a-nodejs-22.18.0-source/deps/v8/include/v8.h:24:
       > npm error In file included from /nix/store/cpgkhs4w40l3mj8pqjrl0w9sy7c01y0a-nodejs-22.18.0-source/deps/v8/include/v8-array-buffer.h:13:
       > npm error In file included from /nix/store/cpgkhs4w40l3mj8pqjrl0w9sy7c01y0a-nodejs-22.18.0-source/deps/v8/include/v8-object.h:10:
       > npm error /nix/store/cpgkhs4w40l3mj8pqjrl0w9sy7c01y0a-nodejs-22.18.0-source/deps/v8/include/v8-persistent-handle.h:512:26: warning: cast from 'typename WeakCallbackInfo<ObjectWrap>::Callback' (aka 'void (*)(const WeakCallbackInfo<ObjectWrap> &)') to 'Callback' (aka 'void (*)(const WeakCallbackInfo<void> &)') converts to incompatible function type [-Wcast-function-type-mismatch]
       > npm error   512 |                          reinterpret_cast<Callback>(callback), type);
       > npm error       |                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > npm error ../../nan/nan_object_wrap.h:64:50: note: in instantiation of function template specialization 'v8::PersistentBase<v8::Object>::SetWeak<Nan::ObjectWrap>' requested here
       > npm error    64 |     persistent().v8::PersistentBase<v8::Object>::SetWeak(
       > npm error       |                                                  ^
       > npm error 5 warnings and 1 error generated.
       > npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/9yqq8szyz3qx8q6xlv1s3arhw4112wc8-nodejs-22.18.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
       > npm error gyp ERR! System Darwin 24.6.0
       > npm error gyp ERR! command "/nix/store/9yqq8szyz3qx8q6xlv1s3arhw4112wc8-nodejs-22.18.0/bin/node" "/nix/store/9yqq8szyz3qx8q6xlv1s3arhw4112wc8-nodejs-22.18.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /private/tmp/nix-build-gemini-cli-0.2.2.drv-0/source/node_modules/node-pty
       > npm error gyp ERR! node -v v22.18.0
       > npm error gyp ERR! node-gyp -v v11.2.0
       > npm error gyp ERR! not ok
       > npm error Log files were not written due to an error writing to the directory: /nix/store/84sg8lqy70bbadfvp0dknl25cvwssjrs-gemini-cli-0.2.2-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       For full logs, run:
         nix log /nix/store/p7hl3ajmn9mnsqkh2ipkxyxm1405g2jj-gemini-cli-0.2.2.drv
error: 1 dependencies of derivation '/nix/store/i8sgy37s1nl0wqd2frsc2ynr0b30mk7v-review-shell.drv' failed to build
```
