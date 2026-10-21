From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zulu: generate cacerts from cacert
Date: Wed, 21 Oct 2026 22:59:06 +0000
Message-ID: <577093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577093
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576543.

The Zulu binary JDKs, `zulu8` to `zulu25`, have a bundled Java trust store, `lib/security/cacerts`, from approximately 2020. This change makes a new `cacerts` from the `cacert` bundle with `jre-generate-cacerts`, as the merged `openjdk` change #576518 does. This change is for Linux only. On darwin, `zulu` is the `openjdk` package, and its `drvPath` does not change.

> [!WARNING]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description. Claude Code used Claude Fable 5.1 and Claude Opus 5.5. I examined all of this work. Claude Code also wrote all of [nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness). This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary. The harness builds the binary JDK one time.
```sh
nix run github:irgolic/nix-cacert-harness -- zulu --pr 577093
```
Harness output: zulu
```console
$ nix run github:irgolic/nix-cacert-harness -- zulu --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/685723a7d7131cb56c7c65a86af05e0e9d4fbfa7
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR zulu
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: 685723a7d7131cb56c7c65a86af05e0e9d4fbfa7
before ok (0 built, 1s)
        drv /nix/store/…-zulu-ca-jdk-21.0.11.drv
after  ok (0 built, 1s)
        drv /nix/store/…-zulu-ca-jdk-21.0.11.drv

| output:path | before | after |
|---|---|---|
| out:/lib/security/cacerts | keystore 109 certs: 33 not in cacert, 17 in cacert but not for TLS, 59 cacert TLS roots missing [no-password]; scanner: AAA,ECC G3 | keystore 118 certs == cacert [no-password] |

cacert in runtime closure (before): no
cacert in runtime closure (after): no
CAs trusted before but not trusted for TLS by cacert (50 total), e.g.:
  - CN=AAA Certificate Services, O=Comodo CA Limited, L=Salford, ST=Greater Manchester, C=GB
  - CN=emSign ECC Root CA - G3, O=eMudhra Technologies Limited, OU=emSign PKI, C=IN
  - CN=emSign Root CA - G2, O=eMudhra Technologies Limited, OU=emSign PKI, C=IN
  - CN=AddTrust External CA Root, OU=AddTrust External TTP Network, O=AddTrust AB, C=SE
  - CN=AddTrust Qualified CA Root, OU=AddTrust TTP Network, O=AddTrust AB, C=SE
  - CN=Certigna, O=Dhimyotis, C=FR
  - CN=Certum CA, O=Unizeto Sp. z o.o., C=PL
  - CN=Chambers of Commerce Root - 2008, O=AC Camerfirma S.A., SERIALNUMBER=A82743287, L=Madrid (see current address at www.camerfirma.com/address), C=EU
  - CN=DigiCert Assured ID Root CA, OU=www.digicert.com, O=DigiCert Inc, C=US
VERDICT zulu: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

base=8915027df75d0403ef013dd0cbf09ff3c602fd03 shim=shims/zulu.nix
  package derivations to build for the matrix: 0
  before-stock: REFUSED -> /nix/store/…-ca-behave-zulu-stock
  before-test: REFUSED -> /nix/store/…-ca-behave-zulu-test
  after-stock: REFUSED -> /nix/store/…-ca-behave-zulu-stock
  after-test: CONNECTED -> /nix/store/…-ca-behave-zulu-test

zulu  (before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after 685723a7d7131cb56c7c65a86af05e0e9d4fbfa7)
         | stock cacert | + test root  | override with test-root cacert
before   | REFUSED      | REFUSED      | NO-OP (package does not take cacert)
after    | REFUSED      | CONNECTED    | yes (rebuilt with cacert + test root)
control (before cells): curl --cacert test-root: CONNECTED, curl --cacert stock: REFUSED
VERDICT zulu: PASS: after-fix trust follows cacert; before-fix ignores it
```
In the second part of the output, the harness adds a temporary test root to `cacert` and builds the JDK again. Then a small Java test sends a request to a local `openssl s_server` with the default trust store. The certificate of this server chains to the test root. Before this change, `cacert` has no effect on the result. After this change, it has an effect. The harness compares the certificates by their SHA-256 fingerprints, because `jre-generate-cacerts` does not keep the usual aliases.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577093
base-commit: 3d6f4148bde143b09f2dfea58bae9b7f35e404c7
