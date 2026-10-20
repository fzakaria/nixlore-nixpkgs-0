From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vector: use the system CA store for postgres, doris and mongodb_metrics
Date: Tue, 20 Oct 2026 22:52:00 +0000
Message-ID: <576584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576584
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vector uses OpenSSL with openssl-probe for most components. These already read SSL_CERT_FILE or the system bundle. Three rustls components used the compiled-in webpki-roots store instead:

- postgres and doris sinks (sqlx feature tls-rustls-ring). Switch to tls-rustls-ring-native-roots, which reads the system store.
- mongodb_metrics source (mongodb rustls-tls). The driver uses webpki-roots when no tlsCAFile is set. Set it from SSL_CERT_FILE, which vector sets at startup through openssl-probe.

Also bump webpki-roots to 1.0.10 (0.26.1 to the 0.26.11 shim) and rustls-webpki to 0.103.16 for the copies that stay in the binary. These drop emSign ECC Root CA - G3 and block the revoked eMudhra intermediates.

Tested on x86_64-linux with a private test CA in SSL_CERT_FILE and local TLS servers signed by it: the old postgres sink (sslmode=verify-full) and mongodb_metrics source fail with `UnknownIssuer` even with the test CA, so they ignored the system store; the new ones connect, and fail against the same servers with the normal system bundle. The OpenSSL-based `http_client` source uses the system store before and after. The scanner (https://github.com/zimbatm/nix-cacert-scan) finds 151 embedded roots with emSign ECC Root CA - G3 and AAA Certificate Services before, and 117 without them after. nats over wss was not tested at runtime.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576584
base-commit: e59eb77f8da0f13ce99c02ebd518359ddb9f0dd3
