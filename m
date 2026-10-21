From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] temurin-bin: generate cacerts from cacert
Date: Wed, 21 Oct 2026 23:00:45 +0000
Message-ID: <577094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577094
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576543.

Heads up, most of this change is a reindent – you can press "hide whitespace" in the diff to make it easier to read.

The Temurin binary JDKs, `temurin-bin` and `temurin-jre-bin`, have a bundled Java trust store, `lib/security/cacerts`. This change makes a new `cacerts` from the `cacert` bundle with `jre-generate-cacerts`, as the merged `openjdk` change #576518 does. `temurin-bin` is also the bootstrap JDK of `openjdk`. Thus, this change adds the argument `regenerateCacerts`, and `openjdk` sets it to `false` for its bootstrap JDK. The `drvPath` of each `openjdk` does not change. This change does not change `jmods/java.base.jmod` or the darwin packages.

The JDKs `semeru-bin` and `semeru-jre-bin` also come from `temurin-bin/jdk-linux-base.nix`. At this time, their JVM does not start on nixpkgs, and it shows this error: `cannot enable executable stack as shared object requires: Invalid argument`. This occurs because glibc 2.41 and newer versions do not accept a library that must have an executable stack, and `libj9vm29.so` is such a library. Thus, it is not possible to use `keytool` at build time. This change sets `regenerateCacerts = false` for these two packages, and their `drvPath` does not change. The repair of these two packages (a new version, or `meta.broken`) is a different task.

> [!WARNING]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description. Claude Code used Claude Fable 5.1 and Claude Opus 5.5. I examined all of this work. Claude Code also wrote all of [nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness). This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary. The harness builds the binary JDK one time.
```sh
nix run github:irgolic/nix-cacert-harness -- temurin-bin --pr 577094
nix run github:irgolic/nix-cacert-harness -- temurin-jre-bin --pr 577094
```
Harness output: temurin-bin
```console
$ nix run github:irgolic/nix-cacert-harness -- temurin-bin --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/f2957b081271777e3141ea91c8ed22c752f3c919
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR temurin-bin
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: f2957b081271777e3141ea91c8ed22c752f3c919
before ok (0 built, 1s)
        drv /nix/store/…-temurin-bin-21.0.12.drv
after  ok (0 built, 1s)
        drv /nix/store/…-temurin-bin-21.0.12.drv

| output:path | before | after |
|---|---|---|
| out:/lib/security/cacerts | keystore 118 certs: 4 not in cacert, 1 in cacert but not for TLS, 5 cacert TLS roots missing [no-password]; scanner: ECC G3 | keystore 118 certs == cacert [no-password] |

cacert in runtime closure (before): no
cacert in runtime closure (after): no
CAs trusted before but not trusted for TLS by cacert (5 total), e.g.:
  - CN=emSign ECC Root CA - C3, O=eMudhra Inc, OU=emSign PKI, C=US
  - CN=emSign ECC Root CA - G3, O=eMudhra Technologies Limited, OU=emSign PKI, C=IN
  - CN=emSign Root CA - C1, O=eMudhra Inc, OU=emSign PKI, C=US
  - C=DE, O=Atos, CN=Atos TrustedRoot 2011
  - OU=ePKI Root Certification Authority, O="Chunghwa Telecom Co., Ltd.", C=TW
VERDICT temurin-bin: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

base=8915027df75d0403ef013dd0cbf09ff3c602fd03 shim=shims/java-runtime.nix
  package derivations to build for the matrix: 1 temurin-bin-21.0.12.drv
  before-stock: REFUSED -> /nix/store/…-ca-behave-temurin-bin-stock
  before-test: REFUSED -> /nix/store/…-ca-behave-temurin-bin-test
  after-stock: REFUSED -> /nix/store/…-ca-behave-temurin-bin-stock
  after-test: CONNECTED -> /nix/store/…-ca-behave-temurin-bin-test

temurin-bin  (before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after f2957b081271777e3141ea91c8ed22c752f3c919)
         | stock cacert | + test root  | override with test-root cacert
before   | REFUSED      | REFUSED      | NO-OP (package does not take cacert)
after    | REFUSED      | CONNECTED    | yes (rebuilt with cacert + test root)
control (before cells): curl --cacert test-root: CONNECTED, curl --cacert stock: REFUSED
VERDICT temurin-bin: PASS: after-fix trust follows cacert; before-fix ignores it
```
Harness output: temurin-jre-bin
```console
$ nix run github:irgolic/nix-cacert-harness -- temurin-jre-bin --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/f2957b081271777e3141ea91c8ed22c752f3c919
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR temurin-jre-bin
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: f2957b081271777e3141ea91c8ed22c752f3c919
before ok (0 built, 1s)
        drv /nix/store/…-temurin-jre-bin-21.0.12.drv
after  ok (0 built, 1s)
        drv /nix/store/…-temurin-jre-bin-21.0.12.drv

| output:path | before | after |
|---|---|---|
| out:/lib/security/cacerts | keystore 118 certs: 4 not in cacert, 1 in cacert but not for TLS, 5 cacert TLS roots missing [no-password]; scanner: ECC G3 | keystore 118 certs == cacert [no-password] |

cacert in runtime closure (before): no
cacert in runtime closure (after): no
CAs trusted before but not trusted for TLS by cacert (5 total), e.g.:
  - CN=emSign ECC Root CA - C3, O=eMudhra Inc, OU=emSign PKI, C=US
  - CN=emSign ECC Root CA - G3, O=eMudhra Technologies Limited, OU=emSign PKI, C=IN
  - CN=emSign Root CA - C1, O=eMudhra Inc, OU=emSign PKI, C=US
  - C=DE, O=Atos, CN=Atos TrustedRoot 2011
  - OU=ePKI Root Certification Authority, O="Chunghwa Telecom Co., Ltd.", C=TW
VERDICT temurin-jre-bin: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

base=8915027df75d0403ef013dd0cbf09ff3c602fd03 shim=shims/java-runtime.nix
  package derivations to build for the matrix: 1 temurin-jre-bin-21.0.12.drv
  before-stock: REFUSED -> /nix/store/…-ca-behave-temurin-jre-bin-stock
  before-test: REFUSED -> /nix/store/…-ca-behave-temurin-jre-bin-test
  after-stock: REFUSED -> /nix/store/…-ca-behave-temurin-jre-bin-stock
  after-test: CONNECTED -> /nix/store/…-ca-behave-temurin-jre-bin-test

temurin-jre-bin  (before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after f2957b081271777e3141ea91c8ed22c752f3c919)
         | stock cacert | + test root  | override with test-root cacert
before   | REFUSED      | REFUSED      | NO-OP (package does not take cacert)
after    | REFUSED      | CONNECTED    | yes (rebuilt with cacert + test root)
control (before cells): curl --cacert test-root: CONNECTED, curl --cacert stock: REFUSED
VERDICT temurin-jre-bin: PASS: after-fix trust follows cacert; before-fix ignores it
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577094
base-commit: 24ef39abb78b9071e924cfd40fa74f569bd915b2
