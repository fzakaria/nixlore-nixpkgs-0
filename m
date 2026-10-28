From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] awscli2: make the vendored botocore prefer the system CA bundle
Date: Wed, 28 Oct 2026 23:27:28 +0000
Message-ID: <580294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580294
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[backport]: awscli2: devendor certs

awscli2 uses its own copy of botocore (awscli/botocore), not
python3Packages.botocore. It copies the cacert bundle into
awscli/botocore/cacert.pem at build time. It ignores
NIX_SSL_CERT_FILE, SSL_CERT_FILE and the system store at run time.

Override where() in awscli/botocore/httpsession.py so that
get_cert_path() returns NIX_SSL_CERT_FILE, SSL_CERT_FILE,
/etc/ssl/certs/ca-certificates.crt or /etc/ssl/cert.pem when one
exists. The previous behaviour stays as the fallback. AWS_CA_BUNDLE and
the ca_bundle setting still take precedence.

The S3 CRT transfer client still uses DEFAULT_CA_BUNDLE (the cacert
copy), because awscrt cannot read the "TRUSTED CERTIFICATE" blocks in
ca-bundle.crt.

Part of #576541.

(cherry picked from commit 23a59d049dd98b966f791d83e3b8fe1e0ac56352)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580294
base-commit: d06206ddfc5c7d965354c30d8de92dee3c7e459a
