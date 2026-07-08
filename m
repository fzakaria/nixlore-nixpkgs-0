From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs_24: fix riscv64-linux build
Date: Wed, 08 Jul 2026 08:20:00 +0000
Message-ID: <539503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539503
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

With new version of nodejs (24.16.0) have see issue on native hardware :
```
nodejs-slim> not ok 410 client-proxy/test-https-proxy-fetch
nodejs-slim>   ---
nodejs-slim>   duration_ms: 923.62900
nodejs-slim>   severity: fail
nodejs-slim>   exitcode: 1
nodejs-slim>   stack: |-
nodejs-slim>     [CLOSE] 1 null
nodejs-slim>     [STDERR] node:internal/modules/run_main:107
nodejs-slim>         triggerUncaughtException(
nodejs-slim>         ^
nodejs-slim>     
nodejs-slim>     [TypeError: fetch failed] {
nodejs-slim>       [cause]: HTTPParserError: Response does not match the HTTP/1.1 protocol (Invalid header value char)
nodejs-slim>           at Parser.execute (node:internal/deps/undici/undici:7316:21)
nodejs-slim>           at Parser.readMore (node:internal/deps/undici/undici:7273:16)
nodejs-slim>           at TLSSocket.onHttpSocketReadable (node:internal/deps/undici/undici:7709:22)
nodejs-slim>           at TLSSocket.emit (node:events:509:28)
nodejs-slim>           at emitReadable_ (node:internal/streams/readable:836:12)
nodejs-slim>           at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
nodejs-slim>         code: undefined,
nodejs-slim>         data: 'onnection: keep-alive\r\n' +
nodejs-slim>           'Keep-Alive: timeout=5\r\n' +
nodejs-slim>           'Content-Length: 11\r\n' +
nodejs-slim>           '\r\n' +
nodejs-slim>           'Hello world'
nodejs-slim>       }
nodejs-slim>     }
nodejs-slim>     
nodejs-slim>     Node.js v24.16.0
nodejs-slim>     
nodejs-slim>     node:internal/modules/run_main:107
nodejs-slim>         triggerUncaughtException(
nodejs-slim>         ^
nodejs-slim>     AssertionError [ERR_ASSERTION]: Expected values to be strictly deep-equal:
nodejs-slim>     + actual - expected
nodejs-slim>     
nodejs-slim>       {
nodejs-slim>     +   code: 1,
nodejs-slim>     -   code: 0,
nodejs-slim>         signal: null,
nodejs-slim>     +   stderr: 'node:internal/modules/run_main:107\n' +
nodejs-slim>     +     '    triggerUncaughtException(\n' +
nodejs-slim>     +     '    ^\n' +
nodejs-slim>     +     '\n' +
nodejs-slim>     +     '[TypeError: fetch failed] {\n' +
nodejs-slim>     +     '  [cause]: HTTPParserError: Response does not match the HTTP/1.1 protocol (Invalid header value char)\n' +
nodejs-slim>     +     '      at Parser.execute (node:internal/deps/undici/undici:7316:21)\n' +
nodejs-slim>     +     '      at Parser.readMore (node:internal/deps/undici/undici:7273:16)\n' +
nodejs-slim>     +     '      at TLSSocket.onHttpSocketReadable (node:internal/deps/undici/undici:7709:22)\n' +
nodejs-slim>     +     '      at TLSSocket.emit (node:events:509:28)\n' +
nodejs-slim>     +     '      at emitReadable_ (node:internal/streams/readable:836:12)\n' +
nodejs-slim>     +     '      at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {\n' +
nodejs-slim>     +     '    code: undefined,\n' +
nodejs-slim>     +     "    data: 'onnection: keep-alive\\r\\n' +\n" +
nodejs-slim>     +     "      'Keep-Alive: timeout=5\\r\\n' +\n" +
nodejs-slim>     +     "      'Content-Length: 11\\r\\n' +\n" +
nodejs-slim>     +     "      '\\r\\n' +\n" +
nodejs-slim>     +     "      'Hello world'\n" +
nodejs-slim>     +     '  }\n' +
nodejs-slim>     +     '}\n' +
nodejs-slim>     +     '\n' +
nodejs-slim>     +     'Node.js v24.16.0',
nodejs-slim>     +   stdout: ''
nodejs-slim>     -   stderr: '',
nodejs-slim>     -   stdout: 'Hello world'
nodejs-slim>       }
nodejs-slim>     
nodejs-slim>         at checkProxied (/build/node-v24.16.0/test/common/proxy-server.js:166:10)
nodejs-slim>         at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
nodejs-slim>         at async file:///build/node-v24.16.0/test/client-proxy/test-https-proxy-fetch.mjs:44:1 {
nodejs-slim>       generatedMessage: true,
nodejs-slim>       code: 'ERR_ASSERTION',
nodejs-slim>       actual: {
nodejs-slim>         stderr: 'node:internal/modules/run_main:107\n' +
nodejs-slim>           '    triggerUncaughtException(\n' +
nodejs-slim>           '    ^\n' +
nodejs-slim>           '\n' +
nodejs-slim>           '[TypeError: fetch failed] {\n' +
nodejs-slim>           '  [cause]: HTTPParserError: Response does not match the HTTP/1.1 protocol (Invalid header value char)\n' +
nodejs-slim>           '      at Parser.execute (node:internal/deps/undici/undici:7316:21)\n' +
nodejs-slim>           '      at Parser.readMore (node:internal/deps/undici/undici:7273:16)\n' +
nodejs-slim>           '      at TLSSocket.onHttpSocketReadable (node:internal/deps/undici/undici:7709:22)\n' +
nodejs-slim>           '      at TLSSocket.emit (node:events:509:28)\n' +
nodejs-slim>           '      at emitReadable_ (node:internal/streams/readable:836:12)\n' +
nodejs-slim>           '      at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {\n' +
nodejs-slim>           '    code: undefined,\n' +
nodejs-slim>           "    data: 'onnection: keep-alive\\r\\n' +\n" +
nodejs-slim>           "      'Keep-Alive: timeout=5\\r\\n' +\n" +
nodejs-slim>           "      'Content-Length: 11\\r\\n' +\n" +
nodejs-slim>           "      '\\r\\n' +\n" +
nodejs-slim>           "      'Hello world'\n" +
nodejs-slim>           '  }\n' +
nodejs-slim>           '}\n' +
nodejs-slim>           '\n' +
nodejs-slim>           'Node.js v24.16.0',
nodejs-slim>         stdout: '',
nodejs-slim>         code: 1,
nodejs-slim>         signal: null
nodejs-slim>       },
nodejs-slim>       expected: { stderr: '', code: 0, signal: null, stdout: 'Hello world' },
nodejs-slim>       operator: 'deepStrictEqual',
nodejs-slim>       diff: 'simple'
nodejs-slim>     }
nodejs-slim>     
nodejs-slim>     Node.js v24.16.0
nodejs-slim>   ...
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] riscv64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539503
base-commit: 3bec0b9451290b140d09e9a7e8c2b3c9f6cbdb24
