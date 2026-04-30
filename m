From: "twassman" <twassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs-slim (on staging)
Date: Thu, 30 Apr 2026 09:04:26 +0000
Message-ID: <515013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515013
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

On a copy of staging, I am building `nodejs-slim` (`zzvmbb3sgk65ai78c71wrvayv17g5gc0-nodejs-slim-24.15.0`):
```
nix-build -KA nodejs-slim
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

Tail:
```console
Failed tests:
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /build/node-v24.15.0/test/es-module/test-esm-cjs-exports.js
out/Release/node --experimental-require-module /build/node-v24.15.0/test/es-module/test-require-module.js
out/Release/node --experimental-require-module /build/node-v24.15.0/test/es-module/test-require-module-dynamic-import-1.js
out/Release/node --experimental-require-module /build/node-v24.15.0/test/es-module/test-require-module-dynamic-import-2.js
out/Release/node /build/node-v24.15.0/test/es-module/test-require-module-preload.js
out/Release/node --experimental-require-module /build/node-v24.15.0/test/es-module/test-require-module-twice.js
make: *** [Makefile:596: test-ci-js] Error 1
```
Those failed tests are:
```console
not ok 34 es-module/test-esm-cjs-exports
  ---
  duration_ms: 528.39800
  severity: fail
  exitcode: 1
  stack: |-
    Test failure: 'should support valid CJS exports'
    Location: test/es-module/test-esm-cjs-exports.js:11:3
    AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:
    
    null !== 0
    
        at TestContext.<anonymous> (/build/node-v24.15.0/test/es-module/test-esm-cjs-exports.js:15:12)
        at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
        at async Test.run (node:internal/test_runner/test:1208:7)
        at async Promise.all (index 0)
        at async Suite.run (node:internal/test_runner/test:1619:7)
        at async startSubtestAfterBootstrap (node:internal/test_runner/harness:385:3) {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: null,
      expected: 0,
      operator: 'strictEqual',
      diff: 'simple'
    }
```
```console
not ok 160 es-module/test-require-module
  ---
  duration_ms: 333.50300
  severity: crashed
  exitcode: -11
  stack: |-
    world
```
```console
not ok 171 es-module/test-require-module-dynamic-import-1
  ---
  duration_ms: 264.45100
  severity: crashed
  exitcode: -11
  stack: |-
    world
    world
```
```console
not ok 173 es-module/test-require-module-dynamic-import-2
  ---
  duration_ms: 262.89600
  severity: crashed
  exitcode: -11
  stack: |-
    world
    world
```
```console
not ok 199 es-module/test-require-module-preload
  ---
  duration_ms: 513.62100
  severity: fail
  exitcode: 1
  stack: |-
    [process 16368]: --- stderr ---
    
    [process 16368]: --- stdout ---
    
    [process 16368]: status = null, signal = SIGSEGV
    /build/node-v24.15.0/test/common/child_process.js:112
        throw error;
        ^
    
    Error: - process terminated with status null, expected 0
    - process terminated with signal SIGSEGV, expected null
        at testPreload (/build/node-v24.15.0/test/es-module/test-require-module-preload.js:50:5)
        at Object.<anonymous> (/build/node-v24.15.0/test/es-module/test-require-module-preload.js:91:1)
        at Module._compile (node:internal/modules/cjs/loader:1830:14)
        at Object..js (node:internal/modules/cjs/loader:1961:10)
        at Module.load (node:internal/modules/cjs/loader:1553:32)
        at Module._load (node:internal/modules/cjs/loader:1355:12)
        at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
        at Module.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:154:5)
        at node:internal/main/run_main_module:33:47 {
      options: { cwd: '/build/node-v24.15.0/test/fixtures' },
      command: '/build/node-v24.15.0/out/Release/node --experimental-require-module --require ./es-modules/cjs-exports.mjs ./printA.js'
    }
    
    Node.js v24.15.0
```
```console
not ok 200 es-module/test-require-module-twice
  ---
  duration_ms: 328.20000
  severity: crashed
  exitcode: -11
  stack: |-
    world
    world
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05pre985613.0726a0ecb6d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/w3nchhy5xh8g3y9nl2ckw6wzifpr97d7-nixos/nixos`

### Notify maintainers

@aduh95

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515013
