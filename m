From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] {awscli2, python3Packages.botocore}: use standard-format CA bundle
Date: Sat, 04 Jul 2026 17:27:16 +0000
Message-ID: <538442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538442
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`awscli2` fails to build on `staging-next` with test failures like
```
FAILED tests/unit/customizations/s3/test_factory.py::test_factory_always_acquires_crt_transfer_lock_for_crt_manager[crt-True] - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
= 22 failed, 4532 passed, 4 skipped, 3 deselected, 2 warnings in 98.20s (0:01:38) =
```
due to `ca-bundle.crt`'s format introduced with https://github.com/NixOS/nixpkgs/pull/490115

`ca-bundle.crt`
```
-----BEGIN TRUSTED CERTIFICATE-----
MIIC+TCCAoCgAwIBAgINAKaLeSkAAAAAUNCR+TAKBggqhkjOPQQDAzCBvzELMAkG
...
-----END TRUSTED CERTIFICATE-----
   → Trusted Uses: E-mail Protection   (extra CertAux DER appended after the cert)
```
compared with `ca-no-trust-rules-bundle.crt` which is consistent with upstream's vendored bundle
```
-----BEGIN CERTIFICATE-----
MIIC+TCCAoCgAwIBAgINAKaLeSkAAAAAUNCR+TAKBggqhkjOPQQDAzCBvzELMAkG
...
-----END CERTIFICATE-----
```
this PR replaces `ca-bundle.crt` with  `ca-no-trust-rules-bundle.crt`  and relaxes the `urllib3` pin.

should resolve the failure in https://github.com/NixOS/nixpkgs/pull/535855

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538442
base-commit: 5d1c479b8d620efc82016d4129802fccc462f12d
