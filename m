From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: fix majorVersion check
Date: Fri, 01 May 2026 06:17:37 +0000
Message-ID: <514675.c4358120811@nixpkgs.nixlore.dev>
In-Reply-To: <514675@nixpkgs.nixlore.dev>
References: <514675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514675#issuecomment-4358120811
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this broke `nodejs-slim` build in `staging` as:

```
Failed tests:
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /build/node-v24.15.0/test/es-module/test-esm-cjs-exports.js
out/Release/node --experimental-require-module /build/node-v24.15.0/test/es-module/test-require-module.js
out/Release/node --experimental-require-module /build/node-v24.15.0/test/es-module/test-require-module-dynamic-import-2.js
out/Release/node --experimental-require-module /build/node-v24.15.0/test/es-module/test-require-module-dynamic-import-1.js
out/Release/node --experimental-require-module /build/node-v24.15.0/test/es-module/test-require-module-twice.js
out/Release/node /build/node-v24.15.0/test/es-module/test-require-module-preload.js
make: *** [Makefile:596: test-ci-js] Error 1
```
