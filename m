From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] n98-magerun2: use cacert bundle instead of vendored CA bundle
Date: Sat, 24 Oct 2026 23:19:26 +0000
Message-ID: <578559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578559
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

`n98-magerun2` includes the PHP library `rmccue/requests`. This library has a bundled CA file at `share/php/n98-magerun2/vendor/rmccue/requests/certificates/cacert.pem`. The library uses this file as its default trust store. The harness found 121 certificates in the file. 3 of them are not TLS roots of `cacert`: `emSign ECC Root CA - G3`, `emSign ECC Root CA - C3` and `emSign Root CA - C1`. The change removes the file in `postInstall` and replaces it with a symlink to the `cacert` bundle.

> [!NOTE]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description, with [patchix](https://github.com/antimemes/patchix). Claude Code used Claude Opus 5.5. This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode. As the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) requires, I established confidence in this output: by manual review of the code change and of this description, and with the verification tooling that this description discloses.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary.
```sh
nix run github:irgolic/nix-cacert-harness -- n98-magerun2 --pr 578559 --emudhra
```
Output of harness: n98-magerun2
```console
[1/2] static check + eMudhra chains: offline, reproducible
base (before) = dac5e22db3ed2be013da0eba8050c05140bd3f30
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR n98-magerun2
before: dac5e22db3ed2be013da0eba8050c05140bd3f30   after: worktree <worktree>
before ok (0 built, 1s)
        drv /nix/store/ykwwixbpi8r6v9qqzpqgpv531jicl0ld-n98-magerun2-10.1.0.drv
after  ok (0 built, 2s)
        drv /nix/store/l31dgfzcnwsg0aaadkcd8887z9fhnazf-n98-magerun2-10.1.0.drv

| output:path | before | after |
|---|---|---|
| out:/share/php/n98-magerun2/vendor/rmccue/requests/certificates/cacert.pem | pem 121 certs: 3 not in cacert, 0 in cacert but not for TLS, 0 cacert TLS roots missing; scanner: ECC G3 | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |

cacert in runtime closure (before): no
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (3 total), e.g.:
  - C=IN, OU=emSign PKI, O=eMudhra Technologies Limited, CN=emSign ECC Root CA - G3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign ECC Root CA - C3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign Root CA - C1
VERDICT n98-magerun2: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

eMudhra chains (--emudhra; offline and reproducible): the 14 chains in fixtures/emudhra,
each leaf verified against each store (openssl verify -purpose sslserver, at 2026-10-23):
| output:path | before | after |
|---|---|---|
| out:/share/php/n98-magerun2/vendor/rmccue/requests/certificates/cacert.pem | pem: accepted 7/14 (g3: 7/7, aaa: 0/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
VERDICT n98-magerun2 emudhra: FIXED: before accepted 7/14 compromised eMudhra chains (g3: 7/7, aaa: 0/7, noct: 1/2); after 0/14

[2/2] live eMudhra test hosts: needs network, NOT reproducible offline
==================================================================
LIVE n98-magerun2: needs network; NOT reproducible offline (the static and behavioral checks are)
before: dac5e22db3ed2be013da0eba8050c05140bd3f30   after: worktree <worktree>
shim: shims/n98-magerun2.nix   hosts: https://<host>-emudhra.we-have-a-problem.com/, one request per host per side, 10s timeout
before ok (0 package drvs built, 2s)
        wrapper /nix/store/87g5q0sprzr8al4krqxpq4cqzjc18wcq-ca-live-n98-magerun2
after  ok (0 package drvs built, 3s)
        wrapper /nix/store/jmw12lmw6xcsbv3j2jdh7vcw7rr65zj5-ca-live-n98-magerun2
system store: visible: /etc/ssl/certs/ca-certificates.crt -> nss-cacert-3.131.1/etc/ssl/certs/ca-bundle.crt /etc/pki/tls/certs/ca-bundle.crt -> nss-cacert-3.131.1/etc/ssl/certs/ca-bundle.crt 
              rejects every served chain, so it cannot make a cell CONNECTED
              but it holds the root of dv-g3b-aaa,dv-g3c-aaa with a trust rule that REJECTS it (OpenSSL "certificate rejected"):
              a program that loads it next to its own store (OpenSSL's default paths, e.g. excon) is
              REFUSED there whatever its own store says; --no-system-store shows the package's store alone
control dv-g3b: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3b-emudhra.we-have-a-problem.com.pem (3 certs, valid for the host up to emSign ECC Root CA - G3), stock cacert rejects it
control dv-g3b-aaa: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3b-aaa-emudhra.we-have-a-problem.com.pem (2 certs, valid for the host up to AAA Certificate Services), stock cacert rejects it
control dv-g3c: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3c-emudhra.we-have-a-problem.com.pem (3 certs, valid for the host up to emSign ECC Root CA - G3), stock cacert rejects it
control dv-g3c-aaa: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3c-aaa-emudhra.we-have-a-problem.com.pem (2 certs, valid for the host up to AAA Certificate Services), stock cacert rejects it
  before dv-g3b      CONNECTED      | library default (certificates/cacert.pem): status 200
  before dv-g3b-aaa  REFUSED        | ...es/cacert.pem): cURL error 60: SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
  before dv-g3c      CONNECTED      | library default (certificates/cacert.pem): status 200
  before dv-g3c-aaa  REFUSED        | ...es/cacert.pem): cURL error 60: SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
  after  dv-g3b      REFUSED        | ...es/cacert.pem): cURL error 60: SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
  after  dv-g3b-aaa  REFUSED        | ...es/cacert.pem): cURL error 60: SSL certificate OpenSSL verify result: certificate rejected (28)
  after  dv-g3c      REFUSED        | ...es/cacert.pem): cURL error 60: SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
  after  dv-g3c-aaa  REFUSED        | ...es/cacert.pem): cURL error 60: SSL certificate OpenSSL verify result: certificate rejected (28)

n98-magerun2  (live; before dac5e22db3ed2be013da0eba8050c05140bd3f30, after worktree)
         | dv-g3b         | dv-g3b-aaa     | dv-g3c         | dv-g3c-aaa    
before   | CONNECTED      | REFUSED        | CONNECTED      | REFUSED       
after    | REFUSED        | REFUSED        | REFUSED        | REFUSED       
VERDICT n98-magerun2 live: PASS: before CONNECTED to 2/4 host(s) serving a compromised eMudhra chain (dv-g3b,dv-g3c); after REFUSED on all 4
```
Before the change, the bundled trust store accepted 7 of the 14 eMudhra chains. After the change, it accepts none of them. The live test sent one request to each of the 4 eMudhra test hosts. Before the change, `n98-magerun2` connected to 2 of the 4 hosts. After the change, it connected to none of the 4 hosts.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578559
base-commit: 60b096dcc3309e40f7400504cba23be481c93b3d
