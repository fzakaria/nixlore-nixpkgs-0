From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autopsy: use cacert bundle instead of vendored CA bundles
Date: Sat, 24 Oct 2026 23:40:46 +0000
Message-ID: <578569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578569
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

The Autopsy release `autopsy-4.23.1.zip` has Windows builds of `plaso` and `GStreamer`, and the package copies them into its output. Two files of these builds are bundled CA stores. `autopsy/plaso/plaso-20180818-amd64/certifi/cacert.pem` has 127 certificates, and 55 of them are not in `cacert`. `autopsy/gstreamer/1.0/x86_64/etc/ssl/certs/ca-certificates.crt` has 163 certificates, and 102 of them are not in `cacert`. The two trust stores have `AAA Certificate Services`, but not `emSign ECC Root CA - G3`. In `postInstall`, this change replaces the two files with symlinks to the `ca-bundle.crt` file of `cacert`.

> [!NOTE]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description, with [patchix](https://github.com/antimemes/patchix). Claude Code used Claude Opus 5.5. This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode. As the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) requires, I established confidence in this output: by manual review of the code change and of this description, and with the verification tooling that this description discloses.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary.
```sh
nix run github:irgolic/nix-cacert-harness -- autopsy --pr 578569 --emudhra
```
Output of harness: autopsy
```console
[1/2] static check + eMudhra chains: offline, reproducible
base (before) = dac5e22db3ed2be013da0eba8050c05140bd3f30
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR autopsy
before: dac5e22db3ed2be013da0eba8050c05140bd3f30   after: worktree <worktree>
before ok (0 built, 2s)
        drv /nix/store/8dj7gz9yh2if5i5knldp541qx05z1a1v-autopsy-4.23.1.drv
after  ok (0 built, 4s)
        drv /nix/store/v1cfqida9yzhpca4fiaarssb1c2j7asa-autopsy-4.23.1.drv

| output:path | before | after |
|---|---|---|
| out:/autopsy/gstreamer/1.0/x86_64/etc/ssl/certs/ca-certificates.crt | pem 163 certs: 102 not in cacert, 19 in cacert but not for TLS, 76 cacert TLS roots missing; scanner: AAA | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |
| out:/autopsy/plaso/plaso-20180818-amd64/certifi/cacert.pem | pem 127 certs: 55 not in cacert, 18 in cacert but not for TLS, 64 cacert TLS roots missing; scanner: AAA | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |
| out:/bin/autopsy-mcp-stdio.exe | pem 131 certs: 40 not in cacert, 17 in cacert but not for TLS, 44 cacert TLS roots missing; scanner: AAA,ECC G3 | pem 131 certs: 40 not in cacert, 17 in cacert but not for TLS, 44 cacert TLS roots missing; scanner: AAA,ECC G3 |

inside archives (scanner only; a symlink in the installed output cannot reach them, issue #576542 class):
  before out:/autopsy/modules/ext/google-api-client-2.7.0.jar!com/google/api/client/googleapis/google.p12  roots=37 trusts AAA Certificate Services
  before out:/autopsy/modules/ext/google-api-client-2.7.0.jar!com/google/api/client/googleapis/google.jks  roots=37 trusts AAA Certificate Services
  before out:/autopsy/modules/ext/jython-standalone-2.7.4.jar!Lib/ensurepip/_bundled/pip-19.1-py2.py3-none-any.whl!pip/_vendor/certifi/cacert.pem  roots=134 trusts AAA Certificate Services,emSign ECC Root CA - C3,emSign ECC Root CA - G3,emSign Root CA - C1,emSign Root CA - G1
  after  out:/autopsy/modules/ext/google-api-client-2.7.0.jar!com/google/api/client/googleapis/google.p12  roots=37 trusts AAA Certificate Services
  after  out:/autopsy/modules/ext/google-api-client-2.7.0.jar!com/google/api/client/googleapis/google.jks  roots=37 trusts AAA Certificate Services
  after  out:/autopsy/modules/ext/jython-standalone-2.7.4.jar!Lib/ensurepip/_bundled/pip-19.1-py2.py3-none-any.whl!pip/_vendor/certifi/cacert.pem  roots=134 trusts AAA Certificate Services,emSign ECC Root CA - C3,emSign ECC Root CA - G3,emSign Root CA - C1,emSign Root CA - G1

jar signature blocks (META-INF/*.RSA|DSA|EC: code-signing certificate chains, not trust stores; not counted; listed in static/<side>/sigblocks.tsv):
  before 0 files + 18 in archives
  after 0 files + 18 in archives

cacert in runtime closure (before): no
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (137 total), e.g.:
  - C=GB, O=Comodo CA Limited, CN=AAA Certificate Services
  - C=IN, OU=emSign PKI, O=eMudhra Technologies Limited, CN=emSign ECC Root CA - G3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign ECC Root CA - C3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign Root CA - C1
  - C=AT, O=e-commerce monitoring GmbH, CN=GLOBALTRUST 2020
  - C=BE, O=GlobalSign nv-sa, OU=Root CA, CN=GlobalSign Root CA
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 2
  - C=BM, O=QuoVadis Limited, CN=QuoVadis Root CA 3
  - C=BM, O=QuoVadis Limited, OU=Root Certification Authority, CN=QuoVadis Root Certification Authority
  - C=ch, O=Swisscom, OU=Digital Certificate Services, CN=Swisscom Root CA 1
VERDICT autopsy: NOT FIXED: an after-side store is not equivalent to cacert (see table) (+ bundles inside archives remain, see above)

eMudhra chains (--emudhra; offline and reproducible): the 14 chains in fixtures/emudhra,
each leaf verified against each store (openssl verify -purpose sslserver, at 2026-10-23):
| output:path | before | after |
|---|---|---|
| out:/autopsy/gstreamer/1.0/x86_64/etc/ssl/certs/ca-certificates.crt | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
| out:/autopsy/plaso/plaso-20180818-amd64/certifi/cacert.pem | pem: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
| out:/bin/autopsy-mcp-stdio.exe | pem: accepted 0/14 | pem: accepted 0/14 |
inside archives (zip members, extracted):
| out:/autopsy/modules/ext/google-api-client-2.7.0.jar!com/google/api/client/googleapis/google.jks | keystore: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) | keystore: accepted 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2) |
| out:/autopsy/modules/ext/google-api-client-2.7.0.jar!com/google/api/client/googleapis/google.p12 | n/a (keystore (password changeit): no certificates readable) | n/a (keystore (password changeit): no certificates readable) |
| out:/autopsy/modules/ext/jython-standalone-2.7.4.jar!Lib/ensurepip/_bundled/pip-19.1-py2.py3-none-any.whl!pip/_vendor/certifi/cacert.pem | n/a (nested archive) | n/a (nested archive) |
VERDICT autopsy emudhra: FIXED: before accepted 7/14 compromised eMudhra chains (g3: 0/7, aaa: 7/7, noct: 1/2); after 0/14 (+ after-side archive members accept 7/14 (g3: 0/7, aaa: 7/7, noct: 1/2), see table)

[2/2] live eMudhra test hosts: needs network, NOT reproducible offline
(no shims/autopsy.{nix,sh} or shims/live/autopsy.{nix,sh}: live check skipped)
```
The harness tests the package with the certificate chains of the eMudhra incident. Before this change, the `plaso` file and the `GStreamer` file each accept 7 of the 14 chains (`accepted 7/14`). These files accept the eMudhra intermediate certificates through the Sectigo cross-sign by `AAA Certificate Services`. After this change, the two symlinks accept no chain (`accepted 0/14`). The harness gives `VERDICT autopsy: NOT FIXED` because of `bin/autopsy-mcp-stdio.exe`. This file is a Windows executable with 131 constant root certificates. A symlink cannot change the roots in an executable, thus this change keeps the file. The harness also shows three trust stores in jar files. A symlink cannot change a file in a jar, thus this change does not change them. The harness has no live test for Autopsy.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578569
base-commit: c17757c80527f4688a30b7fcded6df83b0f282a3
