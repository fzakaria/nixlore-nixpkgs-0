From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnustep-base: use cacert bundle instead of vendored CA file
Date: Sun, 25 Oct 2026 01:38:20 +0000
Message-ID: <578593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578593
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

gnustep-base has a bundled CA file, `GSTLS/ca-certificates.crt`, in the resource bundle of the library, in the `lib` output. When the `GSTLSCAFile` user default, `GS_TLS_CA_FILE` and `SSL_CERT_FILE` are not set, GSTLS gives this file to GnuTLS as the default CA file. GSTLS uses the file when it checks the certificate of a server. By default, GNUstep does not check server certificates, thus to use the file, an application must set `GSTLSVerifyServer`, `GS_TLS_VERIFY_S` or the `GSTLSVerify` option of a request. This change replaces the file with a symlink to the `ca-bundle.crt` file of `cacert` in `postInstall`.

> [!NOTE]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description, with [patchix](https://github.com/antimemes/patchix). Claude Code used Claude Opus 5.5. This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode. As the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) requires, I established confidence in this output: by manual review of the code change and of this description, and with the verification tooling that this description discloses.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary. The harness builds gnustep-base from source after this change, and this build is approximately 8 minutes long.
```sh
nix run github:irgolic/nix-cacert-harness -- gnustep-base --pr 578593 --emudhra
```
Output of harness: gnustep-base
```console
$ nix run github:irgolic/nix-cacert-harness -- gnustep-base --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/1a14d4d6b92dd1f0ec4ed367959fdf70cf3ed344 --emudhra
[1/2] static check + eMudhra chains: offline, reproducible
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR gnustep-base
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/1a14d4d6b92dd1f0ec4ed367959fdf70cf3ed344
before ok (0 built, 2s)
        drv /nix/store/…-gnustep-base-1.29.0.drv
after  ok (0 built, 2s)
        drv /nix/store/…-gnustep-base-1.29.0.drv

| output:path | before | after |
|---|---|---|
| lib:/lib/GNUstep/Libraries/gnustep-base/Versions/1.29/Resources/GSTLS/ca-certificates.crt | pem 180 certs: 157 not in cacert, 15 in cacert but not for TLS, 110 cacert TLS roots missing; scanner: AAA | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |

cacert in runtime closure (before): no
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (172 total), e.g.:
  - C=GB, O=Comodo CA Limited, CN=AAA Certificate Services
  - C=AT, O=A-Trust Ges. f. Sicherheitssysteme im elektr. Datenverkehr GmbH, OU=A-Trust-nQual-03, CN=A-Trust-nQual-03
  - C=AT, O=A-Trust Ges. f. Sicherheitssysteme im elektr. Datenverkehr GmbH, OU=A-Trust-Qual-02, CN=A-Trust-Qual-02
  - C=AT, O=A-Trust Ges. für Sicherheitssysteme im elektr. Datenverkehr GmbH, OU=A-Trust-Qual-01, CN=A-Trust-Qual-01
  - C=AT, O=A-Trust, OU=A-Trust-nQual-01, CN=A-Trust-nQual-01
  - C=BE, CN=Belgium Root CA
  - C=BE, CN=Belgium Root CA2
VERDICT gnustep-base: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

eMudhra chains (--emudhra; offline and reproducible): the 14 chains in fixtures/emudhra,
each leaf verified against each store (openssl verify -purpose sslserver, at 2026-10-23):
| output:path | before | after |
|---|---|---|
| lib:/lib/GNUstep/Libraries/gnustep-base/Versions/1.29/Resources/GSTLS/ca-certificates.crt | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
VERDICT gnustep-base emudhra: FIXED: before accepted 7/14 compromised eMudhra chains (g3: 0/7, aaa: 7/7, noct: 1/2); after 0/14

[2/2] live eMudhra test hosts: needs network, NOT reproducible offline
==================================================================
LIVE gnustep-base: needs network; NOT reproducible offline (the static and behavioral checks are)
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/1a14d4d6b92dd1f0ec4ed367959fdf70cf3ed344
shim: shims/live/gnustep-base.nix   hosts: https://<host>-emudhra.we-have-a-problem.com/, one request per host per side, 10s timeout
before ok (0 package drvs built, 1s)
        wrapper /nix/store/…-ca-live-gnustep-base
after  ok (0 package drvs built, 2s)
        wrapper /nix/store/…-ca-live-gnustep-base
system store: visible: /etc/ssl/certs/ca-certificates.crt -> nss-cacert-3.126/etc/ssl/certs/ca-bundle.crt /etc/pki/tls/certs/ca-bundle.crt -> nss-cacert-3.126/etc/ssl/certs/ca-bundle.crt
              rejects every served chain, so it cannot make a cell CONNECTED
              but it holds the root of dv-g3b,dv-g3b-aaa,dv-g3c,dv-g3c-aaa with a trust rule that REJECTS it (OpenSSL "certificate rejected"):
              a program that loads it next to its own store (OpenSSL's default paths, e.g. excon) is
              REFUSED there whatever its own store says; --no-system-store shows the package's store alone
control dv-g3b: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3b-emudhra.we-have-a-problem.com.pem (3 certs, valid for the host up to emSign ECC Root CA - G3), stock cacert rejects it
control dv-g3b-aaa: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3b-aaa-emudhra.we-have-a-problem.com.pem (2 certs, valid for the host up to AAA Certificate Services), stock cacert rejects it
control dv-g3c: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3c-emudhra.we-have-a-problem.com.pem (3 certs, valid for the host up to emSign ECC Root CA - G3), stock cacert rejects it
control dv-g3c-aaa: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3c-aaa-emudhra.we-have-a-problem.com.pem (2 certs, valid for the host up to AAA Certificate Services), stock cacert rejects it
  before dv-g3b      REFUSED        | error: TLS verification: remote certificate is not trusted.
  before dv-g3b-aaa  CONNECTED      | status 200
  before dv-g3c      REFUSED        | error: TLS verification: remote certificate is not trusted.
  before dv-g3c-aaa  CONNECTED      | status 200
  after  dv-g3b      REFUSED        | error: TLS verification: remote certificate is not trusted.
  after  dv-g3b-aaa  REFUSED        | error: TLS verification: remote certificate is not trusted.
  after  dv-g3c      REFUSED        | error: TLS verification: remote certificate is not trusted.
  after  dv-g3c-aaa  REFUSED        | error: TLS verification: remote certificate is not trusted.

gnustep-base  (live; before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after github:irgolic/nixpkgs/1a14d4d6b92dd1f0ec4ed367959fdf70cf3ed344)
         | dv-g3b         | dv-g3b-aaa     | dv-g3c         | dv-g3c-aaa
before   | REFUSED        | CONNECTED      | REFUSED        | CONNECTED
after    | REFUSED        | REFUSED        | REFUSED        | REFUSED
VERDICT gnustep-base live: PASS: before CONNECTED to 2/4 host(s) serving a compromised eMudhra chain (dv-g3b-aaa,dv-g3c-aaa); after REFUSED on all 4
```
The harness tests the package with the certificate chains of the eMudhra incident, from https://emudhra.we-have-a-problem.com/ (only the certificates, not the keys). Before this change, the bundled file accepts 7 of the 14 chains (`accepted 7/14`). Thus, the file accepts the eMudhra intermediate certificates through the Sectigo cross-sign by `AAA Certificate Services`. After this change, the file accepts no chain (`accepted 0/14`). In the second part of the output, a small Objective-C test sends one GET request to each of four test servers with `NSURLConnection`. The test sets `GS_TLS_VERIFY_S=YES`, because without this variable GSTLS does not check the server certificate. Before this change, the test connects to the two servers with the AAA chain. After this change, the test connects to no server.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578593
base-commit: 96daf2fbec9408c3eef1b9ac4cf4fb67f8358245
