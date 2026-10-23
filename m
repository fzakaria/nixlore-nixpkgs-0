From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eclipses: generate the bundled JustJ JRE's cacerts from cacert
Date: Fri, 23 Oct 2026 01:05:20 +0000
Message-ID: <577595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577595
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576543.

The Eclipse packages `eclipses.eclipse-committers`, `-cpp`, `-dsl`, `-embedcpp`, `-java`, `-jee`, `-modeling` and `-rcp` have a bundled JustJ JRE in `eclipse/plugins/org.eclipse.justj.openjdk.*/jre`. This change in `build-eclipse.nix` makes a new `lib/security/cacerts` for this JRE from the `cacert` bundle with `jre-generate-cacerts` and the `keytool` of `jdk`. Eclipse uses `jdk` (`jdk25`) and not this JRE, because `build-eclipse.nix` removes the JustJ `-vm` line from `eclipse.ini`. Thus, this change has an effect only when a different tool starts the bundled JRE. In #576543, the "+1 more" file of each package is a javadoc example in `jre/lib/src.zip`, not a trust store. `eclipse-platform` and `eclipse-sdk` have no JustJ JRE.

> [!WARNING]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description. Claude Code used Claude Fable 5.1 and Claude Opus 5.5. I examined all of this work. Claude Code also wrote all of [nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness). This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary. The other seven packages get the same change from `build-eclipse.nix`.
```sh
nix run github:irgolic/nix-cacert-harness -- eclipses.eclipse-java --pr <this PR>
```
Harness output: eclipses.eclipse-java
```console
$ nix run github:irgolic/nix-cacert-harness -- eclipses.eclipse-java --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/ff12820b84025631641ac710ea026f2d1f932c77
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR eclipses.eclipse-java
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/ff12820b84025631641ac710ea026f2d1f932c77
before ok (0 built, 3s)
        drv /nix/store/…-eclipse-java-4.41.drv
after  ok (0 built, 4s)
        drv /nix/store/…-eclipse-java-4.41.drv

| output:path | before | after |
|---|---|---|
| out:/eclipse/plugins/org.eclipse.justj.openjdk.hotspot.jre.full.linux.x86_64_25.0.4.v20260826-0822/jre/lib/security/cacerts | keystore 118 certs: 4 not in cacert, 1 in cacert but not for TLS, 5 cacert TLS roots missing [no-password]; scanner: ECC G3 | keystore 118 certs == cacert [no-password] |

jar signature blocks (META-INF/*.RSA|DSA|EC: code-signing certificate chains, not trust stores; not counted; listed in static/<side>/sigblocks.tsv):
  before 56 files + 416 in archives
  after 56 files + 416 in archives

cacert in runtime closure (before): no
cacert in runtime closure (after): no
CAs trusted before but not trusted for TLS by cacert (5 total), e.g.:
  - CN=emSign ECC Root CA - C3, O=eMudhra Inc, OU=emSign PKI, C=US
  - CN=emSign ECC Root CA - G3, O=eMudhra Technologies Limited, OU=emSign PKI, C=IN
  - CN=emSign Root CA - C1, O=eMudhra Inc, OU=emSign PKI, C=US
  - C=DE, O=Atos, CN=Atos TrustedRoot 2011
  - OU=ePKI Root Certification Authority, O="Chunghwa Telecom Co., Ltd.", C=TW
VERDICT eclipses.eclipse-java: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

base=8915027df75d0403ef013dd0cbf09ff3c602fd03 shim=shims/eclipses.eclipse-java.nix
  package derivations to build for the matrix: 0
  before-stock: REFUSED -> /nix/store/…-ca-behave-eclipses-eclipse-java-stock
  before-test: REFUSED -> /nix/store/…-ca-behave-eclipses-eclipse-java-test
  after-stock: REFUSED -> /nix/store/…-ca-behave-eclipses-eclipse-java-stock
  after-test: CONNECTED -> /nix/store/…-ca-behave-eclipses-eclipse-java-test

eclipses.eclipse-java  (before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after github:irgolic/nixpkgs/ff12820b84025631641ac710ea026f2d1f932c77)
         | stock cacert | + test root  | override with test-root cacert
before   | REFUSED      | REFUSED      | NO-OP (package does not take cacert)
after    | REFUSED      | CONNECTED    | yes (rebuilt with cacert + test root)
control (before cells): curl --cacert test-root: CONNECTED, curl --cacert stock: REFUSED
VERDICT eclipses.eclipse-java: PASS: after-fix trust follows cacert; before-fix ignores it
```
In the second part of the output, the harness adds a temporary test root to `cacert` and builds `eclipse-java` again. Then a small Java test starts the bundled JustJ JRE and sends a request to a local `openssl s_server` with `HttpsURLConnection` and the default trust store. The package does not patch this JRE, thus the test starts its `bin/java` through the dynamic loader of nixpkgs. The certificate of this server chains to the test root. Before this change, `cacert` has no effect on the result. After this change, it has an effect. The harness compares the certificates by their SHA-256 fingerprints, because `jre-generate-cacerts` does not keep the usual aliases.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577595
base-commit: f0ae3ee5d691b5aca783d7a4409a349875a83252
