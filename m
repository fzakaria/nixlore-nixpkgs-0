From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.13.0 -> 24.13.1
Date: Mon, 16 Feb 2026 21:54:57 +0000
Message-ID: <489097.c3910661337@nixpkgs.nixlore.dev>
In-Reply-To: <489097@nixpkgs.nixlore.dev>
References: <489097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489097#issuecomment-3910661337
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I don't have a 32-bit machine to test

Me neither: `pkgsi686Linux.nodejs-slim` is a package for 64-bit `x86_64-linux` system (if you have any access to those).

> @trofi can you confirm whether reverting https://github.com/NixOS/nixpkgs/commit/6a73a96f6965de8fe0df7e7a59b0642db6b6f85c fixes it?

It is able to apply patches, but fails one test:
```
$ nix build --no-link -f. pkgsi686Linux.nodejs-slim
...
not ok 302 parallel/test-buffer-concat
  ---
  duration_ms: 59.22800
  severity: fail
  exitcode: 1
  stack: |-
    node:assert:487
          throw err;
          ^

    AssertionError [ERR_ASSERTION]: Expected values to be strictly deep-equal:
    + actual - expected

      Comparison {
        code: 'ERR_OUT_OF_RANGE',
    +   message: 'The value of "length" is out of range. It must be >= 0 && <= 2147483647. Received -2'
    -   message: 'The value of "length" is out of range. It must be >= 0 && <= 9007199254740991. Received -2'
      }

        at Object.<anonymous> (/build/node-v24.13.1/test/parallel/test-buffer-concat.js:83:8)
        at Module._compile (node:internal/modules/cjs/loader:1804:14)
        at Object..js (node:internal/modules/cjs/loader:1936:10)
        at Module.load (node:internal/modules/cjs/loader:1525:32)
        at Module._load (node:internal/modules/cjs/loader:1327:12)
        at TracingChannel.traceSync (node:diagnostics_channel:328:14)
        at wrapModuleLoad (node:internal/modules/cjs/loader:245:24)
        at Module.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:154:5)
        at node:internal/main/run_main_module:33:47 {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: RangeError [ERR_OUT_OF_RANGE]: The value of "length" is out of range. It must be >= 0 && <= 2147483647. Received -2
          at validateOffset (node:buffer:136:3)
          at Buffer.concat (node:buffer:620:5)
          at assert.throws.code (/build/node-v24.13.1/test/parallel/test-buffer-concat.js:84:10)
          at getActual (node:assert:611:5)
          at ok.throws (node:assert:759:24)
          at Object.<anonymous> (/build/node-v24.13.1/test/parallel/test-buffer-concat.js:83:8)
          at Module._compile (node:internal/modules/cjs/loader:1804:14)
          at Object..js (node:internal/modules/cjs/loader:1936:10)
          at Module.load (node:internal/modules/cjs/loader:1525:32)
          at Module._load (node:internal/modules/cjs/loader:1327:12) {
        code: 'ERR_OUT_OF_RANGE'
      },
      expected: {
        code: 'ERR_OUT_OF_RANGE',
        message: 'The value of "length" is out of range. It must be >= 0 && <= 9007199254740991. Received -2'
      },
      operator: 'throws',
      diff: 'simple'
    }

    Node.js v24.13.1
  ...
Failed tests:
out/Release/node /build/node-v24.13.1/test/parallel/test-buffer-concat.js
make: *** [Makefile:596: test-ci-js] Error 1
```
