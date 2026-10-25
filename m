From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] julia: use cacert bundle instead of vendored CA bundle
Date: Sun, 25 Oct 2026 00:31:42 +0000
Message-ID: <578574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578574
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

The Julia packages that `generic.nix` builds from source, `julia_110` through `julia_113`, have a bundled CA file, `share/julia/cert.pem`. `NetworkOptions.jl` uses this file when `JULIA_SSL_CA_ROOTS_PATH`, `SSL_CERT_FILE` and `SSL_CERT_DIR` are not set and the system has no CA bundle, for example in build sandboxes and containers. Before this change, `generic.nix` uses `cacert` only during the build, and the installed `cert.pem` is the bundled file. For `julia`, this file has 121 certificates, and `emSign ECC Root CA - G3` is one of them. This change replaces `cert.pem` with a symlink to the `ca-bundle.crt` file of `cacert` in `postInstall`. This is the same change as #577130 for the Julia binary packages.

> [!NOTE]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description, with [patchix](https://github.com/antimemes/patchix). Claude Code used Claude Opus 5.5. This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode. As the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) requires, I established confidence in this output: by manual review of the code change and of this description, and with the verification tooling that this description discloses.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary. The harness builds Julia from source after this change, and the install check of this build includes all of the Julia tests. This build is approximately 2 hours long, and approximately 13.5 GB of free space is necessary. Without `--force-build`, the harness does not do this build. The result of the Julia tests on the output of this change is `SUCCESS` (`70193464 Pass, 448 Broken`). The harness has no live test for `julia`, thus `--shim julia-bin` uses the live test of `julia-bin`, which is also correct for `julia`. `--no-system-store` hides the trust store of the system during the live test: the result then comes from the package only.
```sh
nix run github:irgolic/nix-cacert-harness -- julia --pr 578574 --emudhra --force-build --shim julia-bin --no-system-store
```
Output of harness: julia
```console
$ nix run github:irgolic/nix-cacert-harness -- julia --base 8915027df75d0403ef013dd0cbf09ff3c602fd03 --after github:irgolic/nixpkgs/6662a5f54712919f60e96daec22e5812c338850e --emudhra --force-build --shim julia-bin --no-system-store
[1/2] static check + eMudhra chains: offline, reproducible
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR julia
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/6662a5f54712919f60e96daec22e5812c338850e
before ok (0 built, 47s)
        drv /nix/store/…-julia-1.13.2.drv
after  ok (1 built, 7418s)
        drv /nix/store/…-julia-1.13.2.drv

| output:path | before | after |
|---|---|---|
| out:/share/julia/cert.pem | pem 121 certs: 3 not in cacert, 0 in cacert but not for TLS, 0 cacert TLS roots missing; scanner: ECC G3 | symlink->cacert:ca-bundle.crt pem 169 certs (118 TLS roots + 51 non-TLS, i.e. cacert's own trust-rules bundle) |

cacert in runtime closure (before): no
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (3 total), e.g.:
  - C=IN, OU=emSign PKI, O=eMudhra Technologies Limited, CN=emSign ECC Root CA - G3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign ECC Root CA - C3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign Root CA - C1
VERDICT julia: FIXED: before trusted CAs outside cacert; after: 1 store(s) == cacert, none with extra CAs

eMudhra chains (--emudhra; offline and reproducible): the 14 chains in fixtures/emudhra,
each leaf verified against each store (openssl verify -purpose sslserver, at 2026-10-23):
| output:path | before | after |
|---|---|---|
| out:/share/julia/cert.pem | pem: accepted 7/14 (g3: 7/7, aaa: 0/7, noct: 1/2) | symlink->cacert:ca-bundle.crt pem: accepted 0/14 |
VERDICT julia emudhra: FIXED: before accepted 7/14 compromised eMudhra chains (g3: 7/7, aaa: 0/7, noct: 1/2); after 0/14

[2/2] live eMudhra test hosts: needs network, NOT reproducible offline
==================================================================
LIVE julia: needs network; NOT reproducible offline (the static and behavioral checks are)
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: github:irgolic/nixpkgs/6662a5f54712919f60e96daec22e5812c338850e
shim: shims/julia-bin.nix   hosts: https://<host>-emudhra.we-have-a-problem.com/, one request per host per side, 10s timeout
before ok (0 package drvs built, 2s)
        wrapper /nix/store/…-ca-live-julia
after  ok (0 package drvs built, 2s)
        wrapper /nix/store/…-ca-live-julia
system store: HIDDEN (--no-system-store: empty tmpfs over /etc/ssl /etc/pki, network unchanged)
control dv-g3b: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3b-emudhra.we-have-a-problem.com.pem (3 certs, valid for the host up to emSign ECC Root CA - G3), stock cacert rejects it
control dv-g3b-aaa: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3b-aaa-emudhra.we-have-a-problem.com.pem (2 certs, valid for the host up to AAA Certificate Services), stock cacert rejects it
control dv-g3c: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3c-emudhra.we-have-a-problem.com.pem (3 certs, valid for the host up to emSign ECC Root CA - G3), stock cacert rejects it
control dv-g3c-aaa: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3c-aaa-emudhra.we-have-a-problem.com.pem (2 certs, valid for the host up to AAA Certificate Services), stock cacert rejects it
  before dv-g3b      CONNECTED      | status 200
  before dv-g3b-aaa  REFUSED        | ERROR: RequestError: SSL certificate OpenSSL verify result: unable to get local issuer certificate (20) while requesting https://dv-g3b-aaa-emudhra.we-have-a-pr
  before dv-g3c      CONNECTED      | status 200
  before dv-g3c-aaa  REFUSED        | ERROR: RequestError: SSL certificate OpenSSL verify result: unable to get local issuer certificate (20) while requesting https://dv-g3c-aaa-emudhra.we-have-a-pr
  after  dv-g3b      REFUSED        | ERROR: RequestError: SSL certificate OpenSSL verify result: unable to get local issuer certificate (20) while requesting https://dv-g3b-emudhra.we-have-a-proble
  after  dv-g3b-aaa  REFUSED        | ERROR: RequestError: SSL certificate OpenSSL verify result: certificate rejected (28) while requesting https://dv-g3b-aaa-emudhra.we-have-a-problem.com/
  after  dv-g3c      REFUSED        | ERROR: RequestError: SSL certificate OpenSSL verify result: unable to get local issuer certificate (20) while requesting https://dv-g3c-emudhra.we-have-a-proble
  after  dv-g3c-aaa  REFUSED        | ERROR: RequestError: SSL certificate OpenSSL verify result: certificate rejected (28) while requesting https://dv-g3c-aaa-emudhra.we-have-a-problem.com/

julia  (live; before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after github:irgolic/nixpkgs/6662a5f54712919f60e96daec22e5812c338850e)
         | dv-g3b         | dv-g3b-aaa     | dv-g3c         | dv-g3c-aaa
before   | CONNECTED      | REFUSED        | CONNECTED      | REFUSED
after    | REFUSED        | REFUSED        | REFUSED        | REFUSED
VERDICT julia live: PASS: before CONNECTED to 2/4 host(s) serving a compromised eMudhra chain (dv-g3b,dv-g3c); after REFUSED on all 4
```
The harness tests the package with the certificate chains of the eMudhra incident, from https://emudhra.we-have-a-problem.com/ (only the certificates, not the keys). Before this change, the bundled file accepts 7 of the 14 chains (`accepted 7/14`). Thus, the file accepts the eMudhra intermediate certificates through `emSign ECC Root CA - G3`, but not through `AAA Certificate Services`, because the file does not have this root. After this change, the file accepts no chain (`accepted 0/14`). In the second part of the output, a small Julia test sends one request to each of four test servers with `Downloads.request`. Julia uses a CA bundle in `/etc/ssl` before the bundled file, thus `--no-system-store` makes `/etc/ssl` and `/etc/pki` empty for this test. Before this change, the test connects to the two servers with the G3 chain. After this change, the test connects to no server.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578574
base-commit: c76c4c6d3b3d8a2cb3f218fa63b800b02d24bc6a
