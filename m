From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs_24: fix riscv64-linux build
Date: Fri, 19 Jun 2026 05:22:16 +0000
Message-ID: <533189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533189
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix this issue :
```
nodejs-slim> Failed tests:
nodejs-slim> out/Release/node /build/node-v24.15.0/test/es-module/test-wasm-web-api.js
nodejs-slim> out/Release/node /build/node-v24.15.0/test/client-proxy/test-http-proxy-fetch.mjs
nodejs-slim> out/Release/node /build/node-v24.15.0/test/client-proxy/test-http-set-global-proxy-from-env-fetch-default.mjs
nodejs-slim> out/Release/node /build/node-v24.15.0/test/client-proxy/test-http-set-global-proxy-from-env-fetch-empty.mjs
nodejs-slim> out/Release/node /build/node-v24.15.0/test/client-proxy/test-http-set-global-proxy-from-env-fetch.mjs
nodejs-slim> out/Release/node /build/node-v24.15.0/test/client-proxy/test-http-set-global-proxy-from-env-fetch-no-proxy.mjs
nodejs-slim> out/Release/node /build/node-v24.15.0/test/client-proxy/test-http-set-global-proxy-from-env-fetch-restore.mjs
nodejs-slim> out/Release/node /build/node-v24.15.0/test/client-proxy/test-http-set-global-proxy-from-env-override-fetch.mjs
nodejs-slim> out/Release/node /build/node-v24.15.0/test/client-proxy/test-use-env-proxy-cli-http.mjs
nodejs-slim> out/Release/node /build/node-v24.15.0/test/parallel/test-fetch.mjs
nodejs-slim> out/Release/node --inspect=0 --experimental-network-inspection /build/node-v24.15.0/test/parallel/test-inspector-network-content-type.js
nodejs-slim> out/Release/node --inspect=0 --experimental-network-inspection --expose-internals /build/node-v24.15.0/test/parallel/test-inspector-network-fetch.js
nodejs-slim> out/Release/node --no-use-system-ca /build/node-v24.15.0/test/parallel/test-tls-set-default-ca-certificates-append-fetch.mjs
nodejs-slim> out/Release/node --no-use-system-ca /build/node-v24.15.0/test/parallel/test-tls-set-default-ca-certificates-reset-fetch.mjs
nodejs-slim> out/Release/node --expose-internals /build/node-v24.15.0/test/parallel/test-http2-allow-http1-upgrade-ws.js
nodejs-slim> out/Release/node /build/node-v24.15.0/test/parallel/test-inspector-invalid-protocol.js
nodejs-slim> out/Release/node --inspect=0 --experimental-network-inspection /build/node-v24.15.0/test/parallel/test-inspector-network-websocket.js
nodejs-slim> out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /build/node-v24.15.0/test/report/test-report-exclude-network.js
nodejs-slim> make: *** [Makefile:596: test-ci-js] Error 1
```
Build OK on riscv64 :

https://github.com/user-attachments/assets/470f9a3b-13c2-40ed-b381-011d41dd1dc5

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/533189
base-commit: 7bed2d2f31c2681e30c36b1975c3706fb41f885b
