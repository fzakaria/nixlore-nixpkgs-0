From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] itgmania: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:39:31 +0000
Message-ID: <577807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577807
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

ITGmania has a bundled CA file, `itgmania/Data/ca-bundle.crt`, with 135 certificates. ITGmania reads this file into memory. Its bundled copy of IXWebSocket gives the text to mbedTLS for all HTTP and WebSocket connections. This change replaces the file with a symlink to the `ca-bundle.crt` file of `cacert` in `postInstall`. mbedTLS reads only the `-----BEGIN CERTIFICATE-----` blocks of that file, thus ITGmania gets the 118 TLS roots of `cacert`.

> [!WARNING]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description. Claude Code used Claude Fable 5.1 and Claude Opus 5.5. I examined all of this work. Claude Code also wrote all of [nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness). This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary. The command uses `itgmaniaPackages.itgmania-unwrapped`, because the file and the change are in this package. The `itgmania` package is a `symlinkJoin` of this package, and the harness gives the same result for `itgmania`. ITGmania is unfree, thus the command must start with `NIXPKGS_ALLOW_UNFREE=1`. Hydra does not build unfree packages, thus the harness builds ITGmania from source before and after this change. Each build is approximately 11 minutes long. Without `--force-build`, the harness does not do these builds.
```sh
NIXPKGS_ALLOW_UNFREE=1 nix run github:irgolic/nix-cacert-harness -- itgmaniaPackages.itgmania-unwrapped --pr 577807 --emudhra --force-build
```
Harness output: itgmaniaPackages.itgmania-unwrapped
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix run github:irgolic/nix-cacert-harness -- itgmaniaPackages.itgmania-unwrapped --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/cd1d84bca341aa75371d29a87c0d28ecf784cc0c --emudhra --force-build
[1/2] static check + eMudhra chains: offline, reproducible
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR itgmaniaPackages.itgmania-unwrapped
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/cd1d84bca341aa75371d29a87c0d28ecf784cc0c
before ok (2 built, 691s)
        drv /nix/store/…-itgmania-1.3.0.drv
after  ok (1 built, 686s)
        drv /nix/store/…-itgmania-1.3.0.drv

| output:path | before | after |
|---|---|---|
| out:/itgmania/Data/ca-bundle.crt | pem 135 certs: 31 not in cacert, 18 in cacert but not for TLS, 32 cacert TLS roots missing; scanner: AAA,ECC G3 | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |

cacert in runtime closure (before): no
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (49 total), e.g.:
  - C=GB, O=Comodo CA Limited, CN=AAA Certificate Services
  - C=IN, OU=emSign PKI, O=eMudhra Technologies Limited, CN=emSign ECC Root CA - G3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign ECC Root CA - C3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign Root CA - C1
  - C=AT, O=e-commerce monitoring GmbH, CN=GLOBALTRUST 2020
  - C=BE, O=GlobalSign nv-sa, OU=Root CA, CN=GlobalSign Root CA
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 2
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 3
  - C=CH, O=SwissSign AG, CN=SwissSign Gold CA - G2
  - C=CH, O=SwissSign AG, CN=SwissSign Silver CA - G2
VERDICT itgmaniaPackages.itgmania-unwrapped: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

eMudhra chains (--emudhra; offline and reproducible): the 14 chains in fixtures/emudhra,
each leaf verified against each store (openssl verify -purpose sslserver, at 2026-10-23):
| output:path | before | after |
|---|---|---|
| out:/itgmania/Data/ca-bundle.crt | pem: accepted 14/14 (g3: 7/7, aaa: 7/7, noct: 2/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
VERDICT itgmaniaPackages.itgmania-unwrapped emudhra: FIXED: before accepted 14/14 compromised eMudhra chains (g3: 7/7, aaa: 7/7, noct: 2/2); after 0/14

[2/2] live eMudhra test hosts: needs network, NOT reproducible offline
(no shims/itgmaniaPackages.itgmania-unwrapped.{nix,sh} or shims/live/itgmaniaPackages.itgmania-unwrapped.{nix,sh}: live check skipped)
```
The harness tests the package with the certificate chains of the eMudhra incident, from https://emudhra.we-have-a-problem.com/ (only the certificates, not the keys). Before this change, the bundled file accepts all 14 chains (`accepted 14/14`). Thus, the file accepts the eMudhra intermediate certificates through `emSign ECC Root CA - G3` and through the Sectigo cross-sign by `AAA Certificate Services`. After this change, the file accepts no chain (`accepted 0/14`). The output has no second part, because ITGmania is a game with no headless client.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577807
base-commit: e62424e612316b0f9125a2277665edf0a1329105
