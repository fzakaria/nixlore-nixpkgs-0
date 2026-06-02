From: "ColorfulRhino" <ColorfulRhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nodejs 20 EOL
Date: Tue, 02 Jun 2026 16:12:11 +0000
Message-ID: <515284.c4604348065@nixpkgs.nixlore.dev>
In-Reply-To: <515284@nixpkgs.nixlore.dev>
References: <515284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515284#issuecomment-4604348065
X-GitHub-Login: ColorfulRhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After giving a quick look at dependency-track, it does not compile with more recent versions of nodejs. @e1mo  @xanderio , opening an issue upstream may help accelerate things. And sorry for the ping if you are already aware of this.

The Dependency-Track frontend [was bumped to use Node 22](https://github.com/DependencyTrack/frontend/pull/1556), which builds fine with their GitHub Actions. But the Nix package does not build with Node 22, even when updating to version `5.0.0-rc.3`. From the log I suspect it may be due to the transitive dependency `libxmljs2` not being source-compilable with Node >=22.
```
npm error code 1
npm error path /build/source/node_modules/libxmljs2
npm error command failed
npm error command sh -c node-pre-gyp install --fallback-to-build --loglevel http
npm error make: Entering directory '/build/source/node_modules/libxmljs2/build'
npm error   CXX(target) Release/obj.target/xmljs/src/libxmljs.o
npm error make: Leaving directory '/build/source/node_modules/libxmljs2/build'
npm error Failed to execute '/nix/store/gq9hcb85prkd6gsghzfmil6rbcf8xq9a-nodejs-slim-22.22.3/bin/node /nix/store/i7ycrm2blpar0nyi6v8rprv4sq1hafpv-nodejs-slim-22.22.3-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --loglevel=http --module=/build/source/node_modules/libxmljs2/build/Release/xmljs.node --module_name=xmljs --module_path=/build/source/node_modules/libxmljs2/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v127' (1)
npm error node-pre-gyp http GET https://github.com/marudor/libxmljs2/releases/download/v0.33.0/node-v127-linux-x64-glibc.tar.gz
npm error node-pre-gyp ERR! install request to https://github.com/marudor/libxmljs2/releases/download/v0.33.0/node-v127-linux-x64-glibc.tar.gz failed, reason: getaddrinfo EAI_AGAIN github.com 
npm error node-pre-gyp WARN Pre-built binaries not installable for libxmljs2@0.33.0 and node@22.22.3 (node-v127 ABI, glibc) (falling back to source compile with node-gyp) 
npm error node-pre-gyp WARN Hit error request to https://github.com/marudor/libxmljs2/releases/download/v0.33.0/node-v127-linux-x64-glibc.tar.gz failed, reason: getaddrinfo EAI_AGAIN github.com 
npm error gyp info it worked if it ends with ok
npm error gyp info using node-gyp@11.5.0
npm error gyp info using node@22.22.3 | linux | x64
npm error gyp info ok 
npm error In file included from ../src/libxmljs.h:5,
npm error                  from ../src/libxmljs.cc:7:
npm error ../../nan/nan.h: In function 'void Nan::SetAccessor(v8::Local<v8::ObjectTemplate>, v8::Local<v8::String>, GetterCallback, SetterCallback, v8::Local<v8::Value>, v8::AccessControl, v8::PropertyAttribute, imp::Sig)':
npm error ../../nan/nan.h:2548:19: error: no matching function for call to 'v8::ObjectTemplate::SetAccessor(v8::Local<v8::String>&, void (*&)(v8::Local<v8::Name>, const v8::PropertyCallbackInfo<v8::Value>&), void (*&)(v8::Local<v8::Name>, v8::Local<v8::Value>, const v8::PropertyCallbackInfo<void>&), v8::Local<v8::Object>&, v8::AccessControl&, v8::PropertyAttribute&)'

[...]

npm error make: *** [xmljs.target.mk:165: Release/obj.target/xmljs/src/libxmljs.o] Error 1
npm error gyp ERR! build error 
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/i7ycrm2blpar0nyi6v8rprv4sq1hafpv-nodejs-slim-22.22.3-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Linux 6.12.85
npm error gyp ERR! command "/nix/store/gq9hcb85prkd6gsghzfmil6rbcf8xq9a-nodejs-slim-22.22.3/bin/node" "/nix/store/i7ycrm2blpar0nyi6v8rprv4sq1hafpv-nodejs-slim-22.22.3-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--loglevel=http" "--module=/build/source/node_modules/libxmljs2/build/Release/xmljs.node" "--module_name=xmljs" "--module_path=/build/source/node_modules/libxmljs2/build/Release" "--napi_version=10" "--node_abi_napi=napi" "--napi_build_version=0" "--node_napi_label=node-v127"
npm error gyp ERR! cwd /build/source/node_modules/libxmljs2
npm error gyp ERR! node -v v22.22.3
npm error gyp ERR! node-gyp -v v11.5.0
npm error gyp ERR! not ok 
npm error node-pre-gyp ERR! build error 
npm error node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/gq9hcb85prkd6gsghzfmil6rbcf8xq9a-nodejs-slim-22.22.3/bin/node /nix/store/i7ycrm2blpar0nyi6v8rprv4sq1hafpv-nodejs-slim-22.22.3-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --loglevel=http --module=/build/source/node_modules/libxmljs2/build/Release/xmljs.node --module_name=xmljs --module_path=/build/source/node_modules/libxmljs2/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v127' (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/build/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:519:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:304:5)
npm error node-pre-gyp ERR! System Linux 6.12.85
npm error node-pre-gyp ERR! command "/nix/store/gq9hcb85prkd6gsghzfmil6rbcf8xq9a-nodejs-slim-22.22.3/bin/node" "/build/source/node_modules/.bin/node-pre-gyp" "install" "--fallback-to-build" "--loglevel" "http"
npm error node-pre-gyp ERR! cwd /build/source/node_modules/libxmljs2
npm error node-pre-gyp ERR! node -v v22.22.3
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
```
Does anyone have an idea how this could be solved?
