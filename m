From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.virtualenv: make seeded pip prefer the system CA bundle
Date: Tue, 20 Oct 2026 22:24:28 +0000
Message-ID: <576573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576573
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtualenv ships a pip wheel in virtualenv/seed/wheels/embed and installs it into every venv it makes. That pip adds the cacert.pem of its vendored certifi to the trust store next to the system store. Thus a cacert update alone does not remove a distrusted root (for example emSign ECC Root CA - G3) from pip in such a venv.

Rewrite the embedded pip wheel with the same script and override as the cpython ensurepip wheel. The vendored certifi then returns NIX_SSL_CERT_FILE, SSL_CERT_FILE or /etc/ssl/certs/ca-certificates.crt when one exists. The vendored bundle stays as a fallback.

The two shared files are byte-identical to the ones from the cpython and python3Packages.pip changes, so the branches merge cleanly.

Tested on x86_64-linux in a venv made by the patched virtualenv (pip 26.1.2): `certifi.where()` returns /etc/ssl/certs/ca-certificates.crt; `pip download six` fails with CERTIFICATE_VERIFY_FAILED when SSL_CERT_FILE holds an unrelated self-signed cert, and works with the system bundle. The unpatched wheel downloads even with the bad cert. 237 tests pass. pip-certifi-override.py and ensurepip-certifi.py are byte-identical to #576524 and #576525, so the PRs merge without conflict.

Note: virtualenv on staging already fails to build without this change (`filelock<4,>=3.24.2 not satisfied by version 4.1.2`); with `pythonRelaxDeps = [ "filelock" ]` it builds and the tests pass. That needs a separate fix. Also, virtualenv's periodic update can download a newer, unpatched pip into its app-data; this change covers only the embedded wheels.

Related to: https://github.com/NixOS/nixpkgs/issues/576485
Related to: https://github.com/NixOS/nixpkgs/issues/576542

Assisted-by: Claude Code (claude-opus-5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576573
base-commit: aa936d6660bac89aad7f08eb3f231ca43282684a
