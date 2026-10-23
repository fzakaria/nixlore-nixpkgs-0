From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zoneminder: use cacert bundle instead of vendored CakePHP CA bundle
Date: Fri, 23 Oct 2026 11:38:30 +0000
Message-ID: <577804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577804
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

The API of ZoneMinder, in `share/zoneminder/www/api`, has CakePHP 2.10 with a bundled CA file, `lib/Cake/Config/cacert.pem`. When the caller gives no `cafile`, the `CakeSocket` class of CakePHP uses this file, and `HttpSocket` sets `ssl_verify_peer` to `true` by default. The code of ZoneMinder does not make an `HttpSocket`. Only one path goes from a ZoneMinder installation to this file. When the API gets an XML request body that starts with `https://`, `Xml::build` of CakePHP downloads from this URL with an `HttpSocket`. This is the only path at runtime, thus the effect of this change is small. This change replaces the file with a symlink to the `ca-bundle.crt` file of `cacert` in `postInstall`.

> [!WARNING]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description. Claude Code used Claude Fable 5.1 and Claude Opus 5.5. I examined all of this work. Claude Code also wrote all of [nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness). This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary. The harness builds ZoneMinder from source a maximum of two times, and each build is approximately 10 minutes long.
```sh
nix run github:irgolic/nix-cacert-harness -- zoneminder --pr 577804 --emudhra
```
Harness output: zoneminder
```console
$ nix run github:irgolic/nix-cacert-harness -- zoneminder --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/a6e7c2334c43ba7e3e479e56df5b330aaa72c111 --emudhra
[1/2] static check + eMudhra chains: offline, reproducible
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR zoneminder
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/a6e7c2334c43ba7e3e479e56df5b330aaa72c111
before ok (0 built, 3s)
        drv /nix/store/…-zoneminder-1.38.6.drv
after  ok (0 built, 2s)
        drv /nix/store/…-zoneminder-1.38.6.drv

| output:path | before | after |
|---|---|---|
| out:/share/zoneminder/www/api/lib/Cake/Config/cacert.pem | pem 152 certs: 96 not in cacert, 19 in cacert but not for TLS, 81 cacert TLS roots missing; scanner: AAA | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |

cacert in runtime closure (before): no
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (115 total), e.g.:
  - C=GB, O=Comodo CA Limited, CN=AAA Certificate Services
  - C=BE, O=GlobalSign nv-sa, OU=Root CA, CN=GlobalSign Root CA
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 2
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 3
  - C=BM, O=QuoVadis Limited, OU=Root Certification Authority, CN=QuoVadis Root Certification Authority
  - C=ch, O=Swisscom, OU=Digital Certificate Services, CN=Swisscom Root CA 1
  - C=ch, O=Swisscom, OU=Digital Certificate Services, CN=Swisscom Root CA 2
VERDICT zoneminder: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

eMudhra chains (--emudhra; offline and reproducible): the 14 chains in fixtures/emudhra,
each leaf verified against each store (openssl verify -purpose sslserver, at 2026-10-23):
| output:path | before | after |
|---|---|---|
| out:/share/zoneminder/www/api/lib/Cake/Config/cacert.pem | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
VERDICT zoneminder emudhra: FIXED: before accepted 7/14 compromised eMudhra chains (g3: 0/7, aaa: 7/7, noct: 1/2); after 0/14

[2/2] live eMudhra test hosts: needs network, NOT reproducible offline
==================================================================
LIVE zoneminder: needs network; NOT reproducible offline (the static and behavioral checks are)
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/a6e7c2334c43ba7e3e479e56df5b330aaa72c111
shim: shims/zoneminder.nix   hosts: https://<host>-emudhra.we-have-a-problem.com/, one request per host per side, 10s timeout
before ok (0 package drvs built, 6s)
        wrapper /nix/store/…-ca-live-zoneminder
after  ok (0 package drvs built, 6s)
        wrapper /nix/store/…-ca-live-zoneminder
system store: visible: /etc/ssl/certs/ca-certificates.crt -> nss-cacert-3.126/etc/ssl/certs/ca-bundle.crt /etc/pki/tls/certs/ca-bundle.crt -> nss-cacert-3.126/etc/ssl/certs/ca-bundle.crt
              rejects every served chain, so it cannot make a cell CONNECTED
              but it holds the root of dv-g3b,dv-g3b-aaa,dv-g3c,dv-g3c-aaa with a trust rule that REJECTS it (OpenSSL "certificate rejected"):
              a program that loads it next to its own store (OpenSSL's default paths, e.g. excon) is
              REFUSED there whatever its own store says; --no-system-store shows the package's store alone
control dv-g3b: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3b-emudhra.we-have-a-problem.com.pem (3 certs, valid for the host up to emSign ECC Root CA - G3), stock cacert rejects it
control dv-g3b-aaa: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3b-aaa-emudhra.we-have-a-problem.com.pem (2 certs, valid for the host up to AAA Certificate Services), stock cacert rejects it
control dv-g3c: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3c-emudhra.we-have-a-problem.com.pem (3 certs, valid for the host up to emSign ECC Root CA - G3), stock cacert rejects it
control dv-g3c-aaa: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3c-aaa-emudhra.we-have-a-problem.com.pem (2 certs, valid for the host up to AAA Certificate Services), stock cacert rejects it
  before dv-g3b      REFUSED        | error:0A000086:SSL routines::certificate verify failed
  before dv-g3b-aaa  CONNECTED      | status 200
  before dv-g3c      REFUSED        | error:0A000086:SSL routines::certificate verify failed
  before dv-g3c-aaa  CONNECTED      | status 200
  after  dv-g3b      REFUSED        | error:0A000086:SSL routines::certificate verify failed
  after  dv-g3b-aaa  REFUSED        | error:0A000086:SSL routines::certificate verify failed
  after  dv-g3c      REFUSED        | error:0A000086:SSL routines::certificate verify failed
  after  dv-g3c-aaa  REFUSED        | error:0A000086:SSL routines::certificate verify failed

zoneminder  (live; before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after github:irgolic/nixpkgs/a6e7c2334c43ba7e3e479e56df5b330aaa72c111)
         | dv-g3b         | dv-g3b-aaa     | dv-g3c         | dv-g3c-aaa
before   | REFUSED        | CONNECTED      | REFUSED        | CONNECTED
after    | REFUSED        | REFUSED        | REFUSED        | REFUSED
VERDICT zoneminder live: PASS: before CONNECTED to 2/4 host(s) serving a compromised eMudhra chain (dv-g3b-aaa,dv-g3c-aaa); after REFUSED on all 4
```
The harness tests the package with the certificate chains of the eMudhra incident, from https://emudhra.we-have-a-problem.com/ (only the certificates, not the keys). Before this change, the bundled file accepts 7 of the 14 chains (`accepted 7/14`). Thus, the file accepts the eMudhra intermediate certificates through the Sectigo cross-sign by `AAA Certificate Services`. After this change, the file accepts no chain (`accepted 0/14`). In the second part of the output, a small PHP test sends one GET request to each of four test servers, as `Xml::build` does. Before this change, the test connects to the two servers with the AAA chain. After this change, the test connects to no server.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577804
base-commit: e62424e612316b0f9125a2277665edf0a1329105
