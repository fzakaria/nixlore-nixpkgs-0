From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.wassima: use cacert bundle instead of vendored CA list
Date: Sun, 25 Oct 2026 16:48:42 +0000
Message-ID: <578891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578891
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576541.

wassima has a bundled CA list, as a Python string in `wassima/_os/_embed.py`, and this list has the eMudhra roots that `cacert` removed. In `postPatch`, this change removes the list and makes `_embed.py` read the `ca-bundle.crt` file of `cacert`. A symlink cannot replace the list, because the list is a string in the code, not a file.

> [!NOTE]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description, with [patchix](https://github.com/antimemes/patchix). Claude Code used Claude Opus 5.5. This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode. As the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) requires, I established confidence in this output: by manual review of the code change and of this description, and with the verification tooling that this description discloses.

### Test

[nix-cacert-harness](https://github.com/irgolic/nix-cacert-harness) examines the package before and after this change. A local copy of nixpkgs is not necessary.
```sh
nix run github:irgolic/nix-cacert-harness -- python3Packages.wassima --pr 578891 --emudhra
```
Output of harness: python3Packages.wassima
```console
[1/2] static check + eMudhra chains: offline, reproducible
base (before) = 8915027df75d0403ef013dd0cbf09ff3c602fd03
reference: fprs4zi8r6227x12qbsd1grvfrpz6201-nss-cacert-3.131.1 TLS roots=118 all=169
==================================================================
ATTR python3Packages.wassima
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: worktree <worktree>
before ok (0 built, 1s)
        drv /nix/store/gbm1wcb040pf91l040zz4inwh6crjy9y-python3.14-wassima-2.1.4.drv
after  ok (0 built, 1s)
        drv /nix/store/cf14wlfwg84ylh78hjqnpyz94q9jahbh-python3.14-wassima-2.1.4.drv

| output:path | before | after |
|---|---|---|
| out:/lib/python3.14/site-packages/wassima/_os/_embed.py | pem 121 certs: 3 not in cacert, 0 in cacert but not for TLS, 0 cacert TLS roots missing; scanner: ECC G3 | no certs of its own; names cacert:ca-bundle.crt (read at run time) |
| out:/lib/python3.14/site-packages/wassima/_os/__pycache__/_embed.cpython-314.opt-1.pyc | pem 121 certs: 3 not in cacert, 0 in cacert but not for TLS, 0 cacert TLS roots missing; scanner: ECC G3 | no certs of its own; names cacert:ca-bundle.crt (read at run time) |
| out:/lib/python3.14/site-packages/wassima/_os/__pycache__/_embed.cpython-314.pyc | pem 121 certs: 3 not in cacert, 0 in cacert but not for TLS, 0 cacert TLS roots missing; scanner: ECC G3 | no certs of its own; names cacert:ca-bundle.crt (read at run time) |

inside archives (scanner only; a symlink in the installed output cannot reach them, issue #576542 class):
  before dist:/wassima-2.1.4-py3-none-any.whl!wassima/_os/_embed.py  roots=118 trusts emSign ECC Root CA - C3,emSign ECC Root CA - G3,emSign Root CA - C1,emSign Root CA - G1

cacert in runtime closure (before): no
cacert in runtime closure (after): yes
CAs trusted before but not trusted for TLS by cacert (3 total), e.g.:
  - C=IN, OU=emSign PKI, O=eMudhra Technologies Limited, CN=emSign ECC Root CA - G3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign ECC Root CA - C3
  - C=US, OU=emSign PKI, O=eMudhra Inc, CN=emSign Root CA - C1
VERDICT python3Packages.wassima: FIXED: before trusted CAs outside cacert; after: 3 store(s) == cacert, none with extra CAs

eMudhra chains (--emudhra; offline and reproducible): the 14 chains in fixtures/emudhra,
each leaf verified against each store (openssl verify -purpose sslserver, at 2026-10-23):
| output:path | before | after |
|---|---|---|
| out:/lib/python3.14/site-packages/wassima/_os/_embed.py | pem: accepted 7/14 (g3: 7/7, aaa: 0/7, noct: 1/2) | names cacert:ca-bundle.crt pem: accepted 0/14 |
| out:/lib/python3.14/site-packages/wassima/_os/__pycache__/_embed.cpython-314.opt-1.pyc | pem: accepted 7/14 (g3: 7/7, aaa: 0/7, noct: 1/2) | names cacert:ca-bundle.crt pem: accepted 0/14 |
| out:/lib/python3.14/site-packages/wassima/_os/__pycache__/_embed.cpython-314.pyc | pem: accepted 7/14 (g3: 7/7, aaa: 0/7, noct: 1/2) | names cacert:ca-bundle.crt pem: accepted 0/14 |
inside archives (zip members, extracted):
| dist:/wassima-2.1.4-py3-none-any.whl!wassima/_os/_embed.py | pem: accepted 7/14 (g3: 7/7, aaa: 0/7, noct: 1/2) | not found |
VERDICT python3Packages.wassima emudhra: FIXED: before accepted 7/14 compromised eMudhra chains (g3: 7/7, aaa: 0/7, noct: 1/2); after 0/14

[2/2] live eMudhra test hosts: needs network, NOT reproducible offline
==================================================================
LIVE python3Packages.wassima: needs network; NOT reproducible offline (the static and behavioral checks are)
before: 8915027df75d0403ef013dd0cbf09ff3c602fd03   after: worktree <worktree>
shim: shims/python3Packages.wassima.nix   hosts: https://<host>-emudhra.we-have-a-problem.com/, one request per host per side, 10s timeout
before ok (0 package drvs built, 1s)
        wrapper /nix/store/47dqghamazg779kf31qjsxjby9fwbm0l-ca-live-python3Packages-wassima
after  ok (0 package drvs built, 2s)
        wrapper /nix/store/yksjdx76axcskipgjgmpq1l4ky9izcvf-ca-live-python3Packages-wassima
system store: visible: /etc/ssl/certs/ca-certificates.crt -> nss-cacert-3.131.1/etc/ssl/certs/ca-bundle.crt /etc/pki/tls/certs/ca-bundle.crt -> nss-cacert-3.131.1/etc/ssl/certs/ca-bundle.crt 
              rejects every served chain, so it cannot make a cell CONNECTED
              but it holds the root of dv-g3b-aaa,dv-g3c-aaa with a trust rule that REJECTS it (OpenSSL "certificate rejected"):
              a program that loads it next to its own store (OpenSSL's default paths, e.g. excon) is
              REFUSED there whatever its own store says; --no-system-store shows the package's store alone
control dv-g3b: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3b-emudhra.we-have-a-problem.com.pem (3 certs, valid for the host up to emSign ECC Root CA - G3), stock cacert rejects it
control dv-g3b-aaa: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3b-aaa-emudhra.we-have-a-problem.com.pem (2 certs, valid for the host up to AAA Certificate Services), stock cacert rejects it
control dv-g3c: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3c-emudhra.we-have-a-problem.com.pem (3 certs, valid for the host up to emSign ECC Root CA - G3), stock cacert rejects it
control dv-g3c-aaa: ok: HTTP 200, served chain == fixtures/emudhra/dv-g3c-aaa-emudhra.we-have-a-problem.com.pem (2 certs, valid for the host up to AAA Certificate Services), stock cacert rejects it
  before dv-g3b      CONNECTED      | status 200
  before dv-g3b-aaa  REFUSED        | ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1082)
  before dv-g3c      CONNECTED      | status 200
  before dv-g3c-aaa  REFUSED        | ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1082)
  after  dv-g3b      REFUSED        | ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1082)
  after  dv-g3b-aaa  REFUSED        | ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1082)
  after  dv-g3c      REFUSED        | ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1082)
  after  dv-g3c-aaa  REFUSED        | ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1082)

python3Packages.wassima  (live; before 8915027df75d0403ef013dd0cbf09ff3c602fd03, after worktree)
         | dv-g3b         | dv-g3b-aaa     | dv-g3c         | dv-g3c-aaa    
before   | CONNECTED      | REFUSED        | CONNECTED      | REFUSED       
after    | REFUSED        | REFUSED        | REFUSED        | REFUSED       
VERDICT python3Packages.wassima live: PASS: before CONNECTED to 2/4 host(s) serving a compromised eMudhra chain (dv-g3b,dv-g3c); after REFUSED on all 4
```
Before the change, the bundled list accepts 7 of the 14 eMudhra chains; after, none. In the live test, wassima connected to two of the four eMudhra test servers before the change, and to no server after.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578891
base-commit: 44ac001ac0cf450892580e70a9871d5f8c8f4865
