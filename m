From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tlaplus-toolbox: generate the bundled JRE's cacerts from cacert
Date: Fri, 23 Oct 2026 01:10:45 +0000
Message-ID: <577600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577600
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576543.

The TLA+ Toolbox, `tlaplus-toolbox`, uses its bundled Java 14 JRE in `libexec/toolbox/plugins/org.lamport.openjdk.linux.x86_64_14.0.1.7/jre`, because `toolbox.ini` sets `-vm` to this JRE. The Java trust store of this JRE, `lib/security/cacerts`, has 93 certificates, and 84 of the TLS roots of `cacert` are not in it. This change makes a new `cacerts` for this JRE from the `cacert` bundle with `jre-generate-cacerts`. The bundled JRE has no `keytool`, thus the change uses the `keytool` of `jdk_headless` at build time.

> [!WARNING]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description. Claude Code used Claude Fable 5.1 and Claude Opus 5.5. I examined all of this work. Claude Code also wrote all of [nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness). This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary.
```sh
nix run github:irgolic/nix-cacert-harness -- tlaplus-toolbox --pr 577600
```
Harness output: tlaplus-toolbox
```console
$ nix run github:irgolic/nix-cacert-harness -- tlaplus-toolbox --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/e3b7063ba3640dd800b122295f7a776d8182c80a
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR tlaplus-toolbox
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/e3b7063ba3640dd800b122295f7a776d8182c80a
before ok (1 built, 84s)
        drv /nix/store/…-tlaplus-toolbox-1.7.4.drv
after  ok (1 built, 240s)
        drv /nix/store/…-tlaplus-toolbox-1.7.4.drv

| output:path | before | after |
|---|---|---|
| out:/libexec/toolbox/plugins/org.lamport.openjdk.linux.x86_64_14.0.1.7/jre/lib/security/cacerts | keystore 93 certs: 45 not in cacert, 14 in cacert but not for TLS, 84 cacert TLS roots missing [no-password]; scanner: AAA | keystore 118 certs == cacert [no-password] |

jar signature blocks (META-INF/*.RSA|DSA|EC: code-signing certificate chains, not trust stores; not counted; listed in static/<side>/sigblocks.tsv):
  before 34 files + 228 in archives
  after 34 files + 228 in archives

cacert in runtime closure (before): no
cacert in runtime closure (after): no
CAs trusted before but not trusted for TLS by cacert (59 total), e.g.:
  - CN=AAA Certificate Services, O=Comodo CA Limited, L=Salford, ST=Greater Manchester, C=GB
  - CN=AddTrust Class 1 CA Root, OU=AddTrust TTP Network, O=AddTrust AB, C=SE
  - CN=AddTrust External CA Root, OU=AddTrust External TTP Network, O=AddTrust AB, C=SE
  - CN=AddTrust Qualified CA Root, OU=AddTrust TTP Network, O=AddTrust AB, C=SE
  - CN=AffirmTrust Commercial, O=AffirmTrust, C=US
  - CN=AffirmTrust Networking, O=AffirmTrust, C=US
  - CN=AffirmTrust Premium ECC, O=AffirmTrust, C=US
VERDICT tlaplus-toolbox: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

base=8915027df75d0403ef013dd0cbf09ff3c602fd03 shim=shims/tlaplus-toolbox.nix
  package derivations to build for the matrix: 1 tlaplus-toolbox-1.7.4.drv
  before-stock: REFUSED -> /nix/store/…-ca-behave-tlaplus-toolbox-stock
  before-test: REFUSED -> /nix/store/…-ca-behave-tlaplus-toolbox-test
  after-stock: REFUSED -> /nix/store/…-ca-behave-tlaplus-toolbox-stock
  after-test: CONNECTED -> /nix/store/…-ca-behave-tlaplus-toolbox-test

tlaplus-toolbox  (before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after github:irgolic/nixpkgs/e3b7063ba3640dd800b122295f7a776d8182c80a)
         | stock cacert | + test root  | override with test-root cacert
before   | REFUSED      | REFUSED      | NO-OP (package does not take cacert)
after    | REFUSED      | CONNECTED    | yes (rebuilt with cacert + test root)
control (before cells): curl --cacert test-root: CONNECTED, curl --cacert stock: REFUSED
VERDICT tlaplus-toolbox: PASS: after-fix trust follows cacert; before-fix ignores it
```
In the second part of the output, the harness adds a temporary test root to `cacert` and builds the package again. Then a small Java test starts the bundled JRE and sends a request to a local `openssl s_server` with `HttpsURLConnection` and the default trust store. The certificate of this server chains to the test root. Before this change, `cacert` has no effect on the result. After this change, it has an effect. The harness compares the certificates by their SHA-256 fingerprints, because `jre-generate-cacerts` does not keep the usual aliases.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577600
base-commit: ee97fc997de7a68fd7dd013d61e1514d65ebf111
