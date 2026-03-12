From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_25: 25.8.0 -> 25.8.1
Date: Thu, 12 Mar 2026 14:29:41 +0000
Message-ID: <498776.c4047217247@nixpkgs.nixlore.dev>
In-Reply-To: <498776@nixpkgs.nixlore.dev>
References: <498776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498776#issuecomment-4047217247
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing on hydra and also failed locally on my machine: https://hydra.nixos.org/build/323985729

Locally (x86_64-linux):
```
nodejs-slim> Failed tests:
nodejs-slim> out/Release/node /build/node-v25.8.1/test/parallel/test-fileurltopathbuffer.js
nodejs-slim> out/Release/node /build/node-v25.8.1/test/parallel/test-fs-readdir-ucs2.js
nodejs-slim> out/Release/node /build/node-v25.8.1/test/client-proxy/test-http-proxy-request-no-proxy.mjs
nodejs-slim> make: *** [Makefile:603: test-ci-js] Error 1
```
```

not ok 1258 parallel/test-fs-readdir-ucs2
  ---
  duration_ms: 136.61800
  severity: fail
  exitcode: 1
  stack: |-
    /build/node-v25.8.1/test/parallel/test-fs-readdir-ucs2.js:23
      throw e;
      ^

    Error: EILSEQ: illegal byte sequence, open '/build/node-v25.8.1/test/.tmp.1262/=�^D�'
        at Object.openSync (node:fs:556:18)
        at Object.<anonymous> (/build/node-v25.8.1/test/parallel/test-fs-readdir-ucs2.js:19:19)
        at Module._compile (node:internal/modules/cjs/loader:1829:14)
        at Object..js (node:internal/modules/cjs/loader:1969:10)
        at Module.load (node:internal/modules/cjs/loader:1552:32)
        at Module._load (node:internal/modules/cjs/loader:1354:12)
        at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
        at Module.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:154:5)
        at node:internal/main/run_main_module:33:47 {
      errno: -84,
      code: 'EILSEQ',
      syscall: 'open',
      path: '/build/node-v25.8.1/test/.tmp.1262/=�\x04�'
    }

    Node.js v25.8.1
  ...
```
```
not ok 1058 parallel/test-fileurltopathbuffer
  ---
  duration_ms: 136.68800
  severity: fail
  exitcode: 1
  stack: |-
    node:fs:2398
        return binding.writeFileUtf8(
                       ^

    Error: EILSEQ: illegal byte sequence, open '/build/node-v25.8.1/test/.tmp.1061/������'
        at writeFileSync (node:fs:2398:20)
        at Object.<anonymous> (/build/node-v25.8.1/test/parallel/test-fileurltopathbuffer.js:58:1)
        at Module._compile (node:internal/modules/cjs/loader:1829:14)
        at Object..js (node:internal/modules/cjs/loader:1969:10)
        at Module.load (node:internal/modules/cjs/loader:1552:32)
        at Module._load (node:internal/modules/cjs/loader:1354:12)
        at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
        at Module.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:154:5)
        at node:internal/main/run_main_module:33:47 {
      errno: -84,
      code: 'EILSEQ',
      syscall: 'open',
      path: '/build/node-v25.8.1/test/.tmp.1061/������'
    }

    Node.js v25.8.1
  ...
```
```
not ok 4077 client-proxy/test-http-proxy-request-no-proxy
  ---
  duration_ms: 513.12300
  severity: fail
  exitcode: 1
  stack: |-
    [STDOUT] Status Code: 200

    [STDOUT] Headers: {
      'content-type': 'text/plain',
      date: 'Thu, 12 Mar 2026 12:31:53 GMT',
      connection: 'keep-alive',
      'keep-alive': 'timeout=5',
      'transfer-encoding': 'chunked'
    }
    Hello World

    [CLOSE] 0 null
    [STDOUT] Status Code: 200
    Headers: {
      'content-type': 'text/plain',
      date: 'Thu, 12 Mar 2026 12:31:53 GMT',
      connection: 'keep-alive',
      'keep-alive': 'timeout=5',
      'transfer-encoding': 'chunked'
    }

    [STDOUT] Hello World

    [CLOSE] 0 null
    Mismatched <anonymous> function calls. Expected exactly 2, actual 3.
        at Module.mustCall (/build/node-v25.8.1/test/common/index.js:451:10)
        at file:///build/node-v25.8.1/test/client-proxy/test-http-proxy-request-no-proxy.mjs:10:41
        at ModuleJob.run (node:internal/modules/esm/module_job:430:25)
        at async node:internal/modules/esm/loader:639:26
        at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:101:5)
  ...
```
