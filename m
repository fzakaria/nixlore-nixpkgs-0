From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] static-server: 1.2.1 -> 1.4.0
Date: Sat, 19 Sep 2026 13:48:13 +0000
Message-ID: <564931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564931
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `static-server` from 1.2.1 to 1.4.0.

Upstream changes (17 commits): https://github.com/eliben/static-server/compare/v1.2.1...v1.4.0

Notable user-facing changes:
- new `-cors` flag for serving CORS headers
- new `-coop` flag for COOP headers
- TLS improvements (`-tls`, `-certfile`, `-keyfile`) now covered by tests
- Go version bumps

The test suite bundled with this release fails out of the box because its TLS certificate expired on 2025-12-20. The certificate checked into `testdata/datafiles/cert.pem` is exercised by `testdata/scripts/serve-pwd-tls.txtar`, which starts the server with `-tls` and then runs `curl --cacert datafiles/cert.pem https://$ADDR/`; once it is past its expiry date, that `curl` (and the `shutdown_tls` helper in `main_test.go`) fail chain verification and the test aborts. This is a test-data problem, not a defect in the Go code.

Rather than switching the TLS test off (`doCheck = false`, or skipping `TestScript/serve-pwd-tls`), the package now regenerates the certificate in `preCheck` using `openssl` (added to `nativeCheckInputs`), writing a fresh self-signed P-256 certificate with SAN `IP:127.0.0.1` into `testdata/datafiles/` before the tests run. This keeps the TLS path under test and means no test-only private key is committed and the certificate cannot expire again.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Testing performed locally:

```console
$ nix-build -A static-server
$ nix-build -A static-server.tests.version
static-server 1.4.0
$ static-server -addr 127.0.0.1:18099 -silent .  # serves ./index.html
```

## AI assistance disclosure

This contribution was prepared with the assistance of an LLM-based tool (`opencode`, model `deepseek/deepseek-flash`); the commit carries an `Assisted-by:` trailer. The changes were reviewed, built and tested locally by the submitter.

[NixOS tests]:
  https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]:
  https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]:
  https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]:
  https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]:
  https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]:
  https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]:
  https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]:
  https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]:
  https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]:
  https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564931
base-commit: 25600d895fb46ec61dd127b001f97c4aa23d0634
