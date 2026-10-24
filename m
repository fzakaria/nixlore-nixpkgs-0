From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pipenv: use cacert bundle instead of vendored CA bundle
Date: Sat, 24 Oct 2026 22:46:31 +0000
Message-ID: <578553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578553
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

`pipenv` bundles a changed copy of `pip` 26.0.1 in `pipenv/patched/pip`. That copy has `certifi` 2026.1.4, with the file `pip/_vendor/certifi/cacert.pem`. The bundled `pip` reads this file for each HTTPS connection, also when it uses `truststore`. The file has 136 certificates. 13 of them are not in `cacert`, and 10 are in `cacert` but not for TLS. The file contains the root `emSign ECC Root CA - G3`. This change replaces the file with a symlink to `${cacert}/etc/ssl/certs/ca-bundle.crt` in `postInstall`. The `rm` command stops the build when a new version moves the file.

> [!NOTE]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description, with [patchix](https://github.com/antimemes/patchix). Claude Code used Claude Opus 5.5. This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode. As the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) requires, I established confidence in this output: by manual review of the code change and of this description, and with the verification tooling that this description discloses.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary.
```sh
nix run github:irgolic/nix-cacert-harness -- pipenv --pr 578553 --emudhra
```
Output of harness: pipenv
```console
[1/2] static check + eMudhra chains: offline, reproducible
base (before) = dac5e22db3ed2be013da0eba8050c05140bd3f30
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR pipenv
before: dac5e22db3ed2be013da0eba8050c05140bd3f30   after: worktree <worktree>
before ok (0 built, 1s)
        drv /nix/store/hb5dx6k4wn3pv6a8y27fhkxlf29i8p3g-pipenv-2026.5.1.drv
after  ok (0 built, 1s)
        drv /nix/store/r4xfsdjjizki6rhqx0r275lxf6h3d8nn-pipenv-2026.5.1.drv

| output:path | before | after |
|---|---|---|
| out:/lib/python3.14/site-packages/pipenv/patched/pip/_vendor/certifi/cacert.pem | pem 136 certs: 13 not in cacert, 10 in cacert but not for TLS, 5 cacert TLS roots missing; scanner: ECC G3 | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |

inside archives (scanner only; a symlink in the installed output cannot reach them, issue #576542 class):
  before dist:/pipenv-2026.5.1-py3-none-any.whl!pipenv/patched/pip/_vendor/certifi/cacert.pem  roots=133 trusts emSign ECC Root CA - C3,emSign ECC Root CA - G3,emSign Root CA - C1,emSign Root CA - G1
  after  dist:/pipenv-2026.5.1-py3-none-any.whl!pipenv/patched/pip/_vendor/certifi/cacert.pem  roots=133 trusts emSign ECC Root CA - C3,emSign ECC Root CA - G3,emSign Root CA - C1,emSign Root CA - G1

cacert in runtime closure (before): yes
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (23 total), e.g.:
  - C=IN, OU=emSign PKI, O=eMudhra Technologies Limited, CN=emSign ECC Root CA - G3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign ECC Root CA - C3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign Root CA - C1
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 2
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 3
  - C=CH, O=SwissSign AG, CN=SwissSign Gold CA - G2
  - C=ES, O=Firmaprofesional SA, CN=FIRMAPROFESIONAL CA ROOT-A WEB
  - C=FR, O=Dhimyotis, CN=Certigna
  - C=GB, O=COMODO CA Limited, CN=COMODO Certification Authority
VERDICT pipenv: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs (+ bundles inside archives remain, see above)

eMudhra chains (--emudhra; offline and reproducible): the 14 chains in fixtures/emudhra,
each leaf verified against each store (openssl verify -purpose sslserver, at 2026-10-23):
| output:path | before | after |
|---|---|---|
| out:/lib/python3.14/site-packages/pipenv/patched/pip/_vendor/certifi/cacert.pem | pem: accepted 7/14 (g3: 7/7, aaa: 0/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
inside archives (zip members, extracted):
| dist:/pipenv-2026.5.1-py3-none-any.whl!pipenv/patched/pip/_vendor/certifi/cacert.pem | pem: accepted 7/14 (g3: 7/7, aaa: 0/7, noct: 1/2) | pem: accepted 7/14 (g3: 7/7, aaa: 0/7, noct: 1/2) |
VERDICT pipenv emudhra: FIXED: before accepted 7/14 compromised eMudhra chains (g3: 7/7, aaa: 0/7, noct: 1/2); after 0/14 (+ after-side archive members accept 7/14 (g3: 7/7, aaa: 0/7, noct: 1/2), see table)

[2/2] live eMudhra test hosts: needs network, NOT reproducible offline
(no shims/pipenv.{nix,sh} or shims/live/pipenv.{nix,sh}: live check skipped)
```
Before the change, the bundled file accepts 7 of the 14 eMudhra chains. It accepts 7 of 7 for `emSign ECC Root CA - G3` and 0 of 7 for `AAA Certificate Services`. After the change, the file is a symlink to the `cacert` bundle, and it accepts none of the 14 chains. The harness did not do the live test, because it has no shim for `pipenv`. The `dist` output keeps the wheel with the bundled file. `pipenv` does not read that wheel.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578553
base-commit: 6e735b1e3092defbce605594ce7e7e40fdd2dc10
