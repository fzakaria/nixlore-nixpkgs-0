From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.4.0 -> 24.4.1
Date: Fri, 18 Jul 2025 20:07:54 +0000
Message-ID: <425602.c3090595977@nixpkgs.nixlore.dev>
In-Reply-To: <425602@nixpkgs.nixlore.dev>
References: <425602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425602#issuecomment-3090595977
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also address the build failure on x86_64-darwin?
```
0x4A6F@darwin01 ~/nixpkgs (git)-[remotes/aduh95/nodejs-24] % nix-build --max-jobs 1 --cores 1 --system x86_64-darwin -A pkgs.nodejs_24
[...]
not ok 2573 parallel/test-runner-output
  ---
  duration_ms: 5193.87300
  severity: fail
  exitcode: 1
  stack: |-
    Test failure: 'test-runner/output/test-runner-watch-spec.mjs'
    Location: test/parallel/test-runner-output.mjs:346:5
    AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:
    + actual - expected
    ... Skipped lines

      '✖ failing test (*ms)\n' +
        '✔ test has ran (*ms)\n' +
    +   'ℹ Error: A resource generated asynchronous activity after the test ended. This activity created the error "Error: EMFILE: too many open files, watch" which triggered an uncaughtException event, caught by the test runner.\n' +
        'ℹ tests 2\n' +
        'ℹ suites 0\n' +
        'ℹ pass 1\n' +
        'ℹ fail 1\n' +
        'ℹ cancelled 0\n' +
    ...
        '      *\n' +
    +   'ℹ Error: A resource generated asynchronous activity after the test ended. This activity created the error "Error: EMFILE: too many open files, watch" which triggered an uncaughtException event, caught by the test runner.\n' +
        'ℹ tests 0\n' +
        'ℹ suites 0\n' +
        'ℹ pass 0\n' +
        'ℹ fail 0\n' +
        'ℹ cancelled 0\n' +

        at assertSnapshot (/private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/common/assertSnapshot.js:63:12)
        at async Module.spawnAndAssert (/private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/common/assertSnapshot.js:98:3)
        at async TestContext.<anonymous> (file:///private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/parallel/test-runner-output.mjs:337:5)
        at async Test.run (node:internal/test_runner/test:1069:7)
        at async Promise.all (index 50)
        at async Suite.run (node:internal/test_runner/test:1466:7)
        at async startSubtestAfterBootstrap (node:internal/test_runner/harness:332:3) {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: '✖ failing test (*ms)\n' +
        '✔ test has ran (*ms)\n' +
        'ℹ Error: A resource generated asynchronous activity after the test ended. This activity created the error "Error: EMFILE: too many open files, watch" which triggered an uncaughtException event, caught by the test runner.\n' +
        'ℹ tests 2\n' +
        'ℹ suites 0\n' +
        'ℹ pass 1\n' +
        'ℹ fail 1\n' +
        'ℹ cancelled 0\n' +
        'ℹ skipped 0\n' +
        'ℹ todo 0\n' +
        '...',
      expected: '✖ failing test (*ms)\n' +
        '✔ test has ran (*ms)\n' +
        'ℹ tests 2\n' +
        'ℹ suites 0\n' +
        'ℹ pass 1\n' +
        'ℹ fail 1\n' +
        'ℹ cancelled 0\n' +
        'ℹ skipped 0\n' +
        'ℹ todo 0\n' +
        'ℹ duration_ms *\n' +
        '...',
      operator: 'strictEqual'
    }

  ...
[...]
not ok 3053 parallel/test-tls-get-ca-certificates-system
  ---
  duration_ms: 262.00400
  severity: crashed
  exitcode: -11
  stack: |-
    ERROR: SecItemCopyMatching failed -50
  ...
not ok 3054 parallel/test-tls-get-ca-certificates-system-without-flag
  ---
  duration_ms: 304.46400
  severity: crashed
  exitcode: -11
  stack: |-
    ERROR: SecItemCopyMatching failed -50
  ...
[...]
not ok 3366 parallel/test-watch-file-shared-dependency
  ---
  duration_ms: 621.72700
  severity: fail
  exitcode: 1
  stack: |-
    Test failure: 'should not remove shared dependencies when unfiltering an owner'
    Location: test/parallel/test-watch-file-shared-dependency.mjs:33:3
    Error: EMFILE: too many open files, watch
        at FSWatcher._handle.onchange (node:internal/fs/watchers:214:21) {
      errno: -24,
      syscall: 'watch',
      code: 'EMFILE',
      filename: null
    }

  ...
[...]
not ok 3671 parallel/test-runner-complex-dependencies
  ---
  duration_ms: 120128.21000
  severity: fail
  exitcode: -15
  stack: |-
    timeout
  ...
[...]
not ok 3736 parallel/test-runner-global-setup-watch-mode
  ---
  duration_ms: 120095.52300
  severity: fail
  exitcode: -15
  stack: |-
    timeout
  ...
[...]
not ok 4226 sequential/test-watch-mode-watch-flags
  ---
  duration_ms: 512.71500
  severity: fail
  exitcode: 1
  stack: |-
    Test failure: 'when multiple `--watch` flags are provided should run as if only one was'
    Location: test/sequential/test-watch-mode-watch-flags.mjs:54:3
    AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:
    + actual - expected

    + 'node:events:485\n' +
    +   "      throw er; // Unhandled 'error' event\n" +
    +   '      ^\n' +
    +   '\n' +
    +   'Error: EMFILE: too many open files, watch\n' +
    +   '    at FSWatcher._handle.onchange (node:internal/fs/watchers:214:21)\n' +
    +   "Emitted 'error' event on FSWatcher instance at:\n" +
    +   '    at FSWatcher._handle.onchange (node:internal/fs/watchers:220:12) {\n' +
    +   '  errno: -24,\n' +
    +   "  syscall: 'watch',\n" +
    +   "  code: 'EMFILE',\n" +
    +   '  filename: null\n' +
    +   '}\n' +
    +   '\n' +
    +   'Node.js v24.4.1\n'
    - ''

        at TestContext.<anonymous> (file:///private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/sequential/test-watch-mode-watch-flags.mjs:69:12)
        at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
        at async Test.run (node:internal/test_runner/test:1069:7)
        at async Promise.all (index 0)
        at async Suite.run (node:internal/test_runner/test:1466:7)
        at async startSubtestAfterBootstrap (node:internal/test_runner/harness:332:3) {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: 'node:events:485\n' +
        "      throw er; // Unhandled 'error' event\n" +
        '      ^\n' +
        '\n' +
        'Error: EMFILE: too many open files, watch\n' +
        '    at FSWatcher._handle.onchange (node:internal/fs/watchers:214:21)\n' +
        "Emitted 'error' event on FSWatcher instance at:\n" +
        '    at FSWatcher._handle.onchange (node:internal/fs/watchers:220:12) {\n' +
        '  errno: -24,\n' +
        "  syscall: 'watch',\n" +
        '...',
      expected: '',
      operator: 'strictEqual'
    }
  ...
[...]

Failed tests:
out/Release/node --expose-internals --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/parallel/test-runner-output.mjs
out/Release/node --use-system-ca --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/parallel/test-tls-get-ca-certificates-system.js
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/parallel/test-tls-get-ca-certificates-system-without-flag.js
out/Release/node --expose-internals --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/parallel/test-watch-file-shared-dependency.mjs
out/Release/node --expose-internals --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/parallel/test-runner-complex-dependencies.mjs
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/parallel/test-runner-global-setup-watch-mode.mjs
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.4.1.drv-0/node-v24.4.1/test/sequential/test-watch-mode-watch-flags.mjs
make: *** [Makefile:589: test-ci-js] Error 1
```
