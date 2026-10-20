From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pixi: use the system CA store by default
Date: Tue, 20 Oct 2026 21:44:44 +0000
Message-ID: <576560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576560
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pixi uses rustls with the bundled webpki root certificates by default. That copy does not get cacert updates, for example the removal of emSign ECC Root CA - G3 after the eMudhra intermediate revocations.

pixi has a PIXI_TLS_ROOT_CERTS setting. Set it to "system" with --set-default, so that pixi uses the system store. Users can still override it with the env var or the --tls-root-certs flag.

Tested on x86_64-linux with `pixi search -c conda-forge numpy`: with the system store replaced by one unrelated root (bwrap) and no SSL_CERT_FILE, the old pixi still works through its bundled roots and the new one fails with `UnknownIssuer`; with the real store both work, and `PIXI_TLS_ROOT_CERTS=webpki` restores the old behaviour. Note: the env var takes precedence over `tls-root-certs` in config.toml.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576560
base-commit: 3feec6772992dbc0c8f697b917039de74c1ccfff
