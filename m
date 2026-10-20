From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uv: use only the system CA store
Date: Tue, 20 Oct 2026 21:42:44 +0000
Message-ID: <576558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576558
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set UV_SYSTEM_CERTS=1 by default with a wrapper. uv then trusts the platform store (SSL_CERT_FILE, SSL_CERT_DIR or /etc/ssl/certs) through rustls-platform-verifier. It does not use the Mozilla roots that webpki-root-certs compiles into the binary. A cacert update now also updates the trust of uv. uvx runs the wrapped uv, so it gets the same setting. Users can still set UV_SYSTEM_CERTS=0 or use --no-system-certs.

Tested on x86_64-linux with `uv pip install --dry-run requests` against PyPI: with /etc/ssl and /etc/pki hidden (bwrap) and no SSL_CERT_FILE, the old uv still works through its bundled roots and the new one fails ("No CA certificates were loaded from the system"); with the system store both work. `uvx` behaves the same. python3Packages.uv uses the same binary.

Related to: https://github.com/NixOS/nixpkgs/issues/576485
Related to: https://github.com/NixOS/nixpkgs/issues/576544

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576558
base-commit: 3feec6772992dbc0c8f697b917039de74c1ccfff
