From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.aliyun-python-sdk-core: use cacert bundle instead of vendored CA file
Date: Fri, 23 Oct 2026 00:27:44 +0000
Message-ID: <577578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577578
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

aliyun-python-sdk-core has a bundled copy of `requests` with a bundled `certifi`, in `aliyunsdkcore/vendored/requests/`. The bundled CA file is `aliyunsdkcore/vendored/requests/packages/certifi/cacert.pem`. `AcsClient` sends all requests through this copy of `requests`. When the client has no `verify` value and `ALIBABA_CLOUD_CA_BUNDLE` is not set, `requests` uses the bundled CA file. This change replaces the installed file with a symlink to the `ca-bundle.crt` file of `cacert` in `postFixup`. Thus, the installed file is a symlink to `cacert`, and `replaceDependencies` can replace `cacert`. The wheel in the `dist` output keeps the bundled file (#576542).

> [!WARNING]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description. Claude Code used Claude Fable 5.1 and Claude Opus 5.5. I examined all of this work. Claude Code also wrote all of [nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness). This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary.
```sh
nix run github:irgolic/nix-cacert-harness -- python3Packages.aliyun-python-sdk-core --pr 577578
```
Harness output: python3Packages.aliyun-python-sdk-core
```console
$ nix run github:irgolic/nix-cacert-harness -- python3Packages.aliyun-python-sdk-core --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/386c6797ed98852ce23cb45252a274135cbe87c1
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR python3Packages.aliyun-python-sdk-core
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/386c6797ed98852ce23cb45252a274135cbe87c1
before ok (0 built, 3s)
        drv /nix/store/…-python3.14-aliyun-python-sdk-core-2.16.0.drv
after  ok (0 built, 2s)
        drv /nix/store/…-python3.14-aliyun-python-sdk-core-2.16.0.drv

| output:path | before | after |
|---|---|---|
| out:/lib/python3.14/site-packages/aliyunsdkcore/vendored/requests/packages/certifi/cacert.pem | pem 132 certs: 61 not in cacert, 18 in cacert but not for TLS, 65 cacert TLS roots missing; scanner: AAA | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |

inside archives (scanner only; a symlink in the installed output cannot reach them, issue #576542 class):
  before dist:/aliyun_python_sdk_core-2.16.0-py3-none-any.whl!aliyunsdkcore/vendored/requests/packages/certifi/cacert.pem  roots=121 trusts AAA Certificate Services
  after  dist:/aliyun_python_sdk_core-2.16.0-py3-none-any.whl!aliyunsdkcore/vendored/requests/packages/certifi/cacert.pem  roots=121 trusts AAA Certificate Services

cacert in runtime closure (before): no
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (79 total), e.g.:
  - C=GB, O=Comodo CA Limited, CN=AAA Certificate Services
  - C=BE, O=GlobalSign nv-sa, OU=Root CA, CN=GlobalSign Root CA
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 2
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 3
  - C=BM, O=QuoVadis Limited, OU=Root Certification Authority, CN=QuoVadis Root Certification Authority
  - C=CH, O=SwissSign AG, CN=SwissSign Gold CA - G2
  - C=CH, O=SwissSign AG, CN=SwissSign Silver CA - G2
VERDICT python3Packages.aliyun-python-sdk-core: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs (+ bundles inside archives remain, see above)

base=8915027df75d0403ef013dd0cbf09ff3c602fd03 shim=shims/python3Packages.aliyun-python-sdk-core.nix
  package derivations to build for the matrix: 1 python3.14-aliyun-python-sdk-core-2.16.0.drv
  before-stock: REFUSED -> /nix/store/…-ca-behave-python3Packages-aliyun-python-sdk-core-stock
  before-test: REFUSED -> /nix/store/…-ca-behave-python3Packages-aliyun-python-sdk-core-test
  after-stock: REFUSED -> /nix/store/…-ca-behave-python3Packages-aliyun-python-sdk-core-stock
  after-test: CONNECTED -> /nix/store/…-ca-behave-python3Packages-aliyun-python-sdk-core-test

python3Packages.aliyun-python-sdk-core  (before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after github:irgolic/nixpkgs/386c6797ed98852ce23cb45252a274135cbe87c1)
         | stock cacert | + test root  | override with test-root cacert
before   | REFUSED      | REFUSED      | NO-OP (package does not take cacert)
after    | REFUSED      | CONNECTED    | yes (rebuilt with cacert + test root)
control (before cells): curl --cacert test-root: CONNECTED, curl --cacert stock: REFUSED
VERDICT python3Packages.aliyun-python-sdk-core: PASS: after-fix trust follows cacert; before-fix ignores it
```
In the second part of the output, the harness adds a temporary test root to `cacert` and builds the package again. Then a small Python test sends a request to a local `openssl s_server` through `HttpResponse` of the SDK, with the default `verify` value. `AcsClient` also sends its requests through `HttpResponse`. The certificate of this server chains to the test root. Before this change, `cacert` has no effect on the result. After this change, it has an effect.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577578
base-commit: 0efde09fa2afb93d2ed7e9c643b4603acee2f0ea
