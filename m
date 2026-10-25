From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-app-engine-go-sdk: use cacert bundle instead of vendored CA bundles
Date: Sun, 25 Oct 2026 01:05:57 +0000
Message-ID: <578583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578583
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #577226.

Part of #576541.

The App Engine SDK for Go, `google-app-engine-go-sdk`, has four bundled CA files in `share/go_appengine/lib`. `appcfg.py` reads `cacerts/cacerts.txt`, and `dev_appserver.py` reads `cacerts/urlfetch_cacerts.txt` for the `urlfetch` API of the local server. The bundled httplib2 and requests libraries read `httplib2/httplib2/cacerts.txt` and `requests/requests/cacert.pem`. This change replaces the four files with symlinks to the `ca-bundle.crt` file of `cacert` in `installPhase`.

> [!NOTE]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description, with [patchix](https://github.com/antimemes/patchix). Claude Code used Claude Opus 5.5. This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode. As the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) requires, I established confidence in this output: by manual review of the code change and of this description, and with the verification tooling that this description discloses.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary.
```sh
nix run github:irgolic/nix-cacert-harness -- google-app-engine-go-sdk --pr 578583 --emudhra
```
Output of harness: google-app-engine-go-sdk
```console
$ nix run github:irgolic/nix-cacert-harness -- google-app-engine-go-sdk --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/7a185814baf9f427dc0ec4a43c1b13a903b1b9a7 --emudhra
[1/2] static check + eMudhra chains: offline, reproducible
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR google-app-engine-go-sdk
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/7a185814baf9f427dc0ec4a43c1b13a903b1b9a7
before ok (0 built, 1s)
        drv /nix/store/…-google-app-engine-go-sdk-1.9.61.drv
after  ok (0 built, 1s)
        drv /nix/store/…-google-app-engine-go-sdk-1.9.61.drv

| output:path | before | after |
|---|---|---|
| out:/share/go_appengine/goroot-1.6/src/crypto/x509/root_darwin_armx.go | pem 191 certs: 151 not in cacert, 16 in cacert but not for TLS, 94 cacert TLS roots missing; scanner: AAA | pem 191 certs: 151 not in cacert, 16 in cacert but not for TLS, 94 cacert TLS roots missing; scanner: AAA |
| out:/share/go_appengine/goroot-1.8/src/crypto/x509/root_darwin_armx.go | pem 191 certs: 151 not in cacert, 16 in cacert but not for TLS, 94 cacert TLS roots missing; scanner: AAA | pem 191 certs: 151 not in cacert, 16 in cacert but not for TLS, 94 cacert TLS roots missing; scanner: AAA |
| out:/share/go_appengine/lib/cacerts/cacerts.txt | pem 60 certs: 35 not in cacert, 11 in cacert but not for TLS, 104 cacert TLS roots missing; scanner: AAA | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |
| out:/share/go_appengine/lib/cacerts/urlfetch_cacerts.txt | pem 156 certs: 90 not in cacert, 19 in cacert but not for TLS, 71 cacert TLS roots missing; scanner: AAA | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |
| out:/share/go_appengine/lib/httplib2/httplib2/cacerts.txt | pem 156 certs: 90 not in cacert, 19 in cacert but not for TLS, 71 cacert TLS roots missing; scanner: AAA | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |
| out:/share/go_appengine/lib/requests/requests/cacert.pem | pem 166 certs: 111 not in cacert, 19 in cacert but not for TLS, 82 cacert TLS roots missing; scanner: AAA | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |

cacert in runtime closure (before): no
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (215 total), e.g.:
  - C=GB, O=Comodo CA Limited, CN=AAA Certificate Services
  - C=AT, O=A-Trust Ges. f. Sicherheitssysteme im elektr. Datenverkehr GmbH, OU=A-Trust-nQual-03, CN=A-Trust-nQual-03
  - C=AT, O=A-Trust Ges. f. Sicherheitssysteme im elektr. Datenverkehr GmbH, OU=A-Trust-Qual-02, CN=A-Trust-Qual-02
  - C=AT, O=A-Trust Ges. für Sicherheitssysteme im elektr. Datenverkehr GmbH, OU=A-Trust-Qual-01, CN=A-Trust-Qual-01
  - C=AT, O=A-Trust, OU=A-Trust-nQual-01, CN=A-Trust-nQual-01
  - C=BE, CN=Belgium Root CA
  - C=BE, CN=Belgium Root CA2
VERDICT google-app-engine-go-sdk: NOT FIXED: an after-side store is not equivalent to cacert (see table)

eMudhra chains (--emudhra; offline and reproducible): the 14 chains in fixtures/emudhra,
each leaf verified against each store (openssl verify -purpose sslserver, at 2026-10-23):
| output:path | before | after |
|---|---|---|
| out:/share/go_appengine/goroot-1.6/src/crypto/x509/root_darwin_armx.go | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) |
| out:/share/go_appengine/goroot-1.8/src/crypto/x509/root_darwin_armx.go | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) |
| out:/share/go_appengine/lib/cacerts/cacerts.txt | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
| out:/share/go_appengine/lib/cacerts/urlfetch_cacerts.txt | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
| out:/share/go_appengine/lib/httplib2/httplib2/cacerts.txt | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
| out:/share/go_appengine/lib/requests/requests/cacert.pem | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
VERDICT google-app-engine-go-sdk emudhra: NOT FIXED: after accepts 7/14 compromised eMudhra chains (g3: 0/7, aaa: 7/7, noct: 1/2) (see table); before accepted 7/14

[2/2] live eMudhra test hosts: needs network, NOT reproducible offline
(no shims/google-app-engine-go-sdk.{nix,sh} or shims/live/google-app-engine-go-sdk.{nix,sh}: live check skipped)
```
The harness tests the package with the certificate chains of the eMudhra incident, from https://emudhra.we-have-a-problem.com/ (only the certificates, not the keys). Before this change, each of the four files accepts 7 of the 14 chains (`accepted 7/14`). Thus, the files accept the eMudhra intermediate certificates through the Sectigo cross-sign by `AAA Certificate Services`. After this change, the four files accept no chain (`accepted 0/14`). The two `VERDICT` lines show `NOT FIXED` because of the two `root_darwin_armx.go` files of the bundled Go 1.6 and Go 1.8, which this change does not change. Go compiles these files only for iOS (`darwin` on `arm` or `arm64`), thus they have no effect on Linux. The output has no second part, because the Python tools of the SDK cannot operate. They are Python 2 code, and the wrapper starts them with `python3`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578583
base-commit: 28d52fae62f38b907ecfc933626240e3c12774bc
