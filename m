From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blink-qt: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:40:01 +0000
Message-ID: <577808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577808
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

Blink, `blink-qt`, has a bundled CA file, `share/blink/tls/ca.crt`. In Blink, the default value of `TLSSettingsExtension.ca_list` is this file. `python3-sipsimple` gives this file to PJSIP for SIP with TLS, and to GnuTLS for MSRP with TLS. This change replaces the file with a symlink to the `ca-bundle.crt` file of `cacert` in `postFixup`. The wheel in the `dist` output keeps the bundled file (#576542).

> [!WARNING]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description. Claude Code used Claude Fable 5.1 and Claude Opus 5.5. I examined all of this work. Claude Code also wrote all of [nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness). This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary. On the `master` branch, blink-qt does not build. Three of its Python dependencies have problems that are not related to this change: `msrplib`, `xcaplib` and `python3-sipsimple`. Thus, the harness builds the package after this change with the test overlay `fixes/unbreak-msrplib.nix`, and it cannot build the package before this change. Start the command in a local copy of nix-cacert-harness, because the overlay is a file in this repository.
```sh
nix run github:irgolic/nix-cacert-harness -- blink-qt --pr 577808 --emudhra --after-overlay fixes/unbreak-msrplib.nix
```
Harness output: blink-qt
```console
$ nix run github:irgolic/nix-cacert-harness -- blink-qt --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/99b54fc4ce941ded0d42d73495de1f7a46a5a31f --emudhra --after-overlay fixes/unbreak-msrplib.nix
[1/2] static check + eMudhra chains: offline, reproducible
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR blink-qt
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/99b54fc4ce941ded0d42d73495de1f7a46a5a31f + overlay unbreak-msrplib.nix
before BUILD FAILED (log: /home/rafael/.cache/nix-cacert-harness/blink-qt/static/before/build.log)
        drv /nix/store/…-blink-qt-6.0.6.drv
after  ok (1 built, 33s)
        drv /nix/store/…-blink-qt-6.0.6.drv

| output:path | before | after |
|---|---|---|
| out:/share/blink/tls/ca.crt | n/a | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |

inside archives (scanner only; a symlink in the installed output cannot reach them, issue #576542 class):
  after  dist:/blink-6.0.6-cp314-cp314-linux_x86_64.whl!blink-6.0.6.data/data/share/blink/tls/ca.crt  roots=125 trusts AAA Certificate Services,emSign ECC Root CA - C3,emSign ECC Root CA - G3,emSign Root CA - C1,emSign Root CA - G1

cacert in runtime closure (after): yes
VERDICT blink-qt: INCOMPLETE (a side was not built) (+ bundles inside archives remain, see above)

eMudhra chains (--emudhra; offline and reproducible): the 14 chains in fixtures/emudhra,
each leaf verified against each store (openssl verify -purpose sslserver, at 2026-10-23):
| output:path | before | after |
|---|---|---|
| out:/share/blink/tls/ca.crt | n/a | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
inside archives (zip members, extracted):
| dist:/blink-6.0.6-cp314-cp314-linux_x86_64.whl!blink-6.0.6.data/data/share/blink/tls/ca.crt | n/a | pem: accepted 14/14 (g3: 7/7, aaa: 7/7, noct: 2/2) |
VERDICT blink-qt emudhra: INCOMPLETE (a side was not built); after accepts 0/14 compromised eMudhra chains (+ after-side archive members accept 14/14 (g3: 7/7, aaa: 7/7, noct: 2/2), see table)

[2/2] live eMudhra test hosts: needs network, NOT reproducible offline
(no shims/blink-qt.{nix,sh} or shims/live/blink-qt.{nix,sh}: live check skipped)
```
The harness tests the package with the certificate chains of the eMudhra incident, from https://emudhra.we-have-a-problem.com/ (only the certificates, not the keys). The harness cannot build the package before this change, thus the result is `INCOMPLETE`. The wheel in the `dist` output keeps the bundled file, and this file accepts all 14 chains (`accepted 14/14`). Before this change, the installed file is the same file (SHA-256 `0553831d…`). Thus, it accepts the eMudhra intermediate certificates through `emSign ECC Root CA - G3` and through the Sectigo cross-sign by `AAA Certificate Services`. After this change, the installed file accepts no chain (`accepted 0/14`). The output has no second part, because Blink has only a GUI, and it makes TLS connections only to SIP servers and MSRP relays.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577808
base-commit: e62424e612316b0f9125a2277665edf0a1329105
