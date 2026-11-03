From: "aidandenlinger" <aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tealdeer: use system CA certificates
Date: Tue, 03 Nov 2026 00:36:54 +0000
Message-ID: <582486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582486
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #576544

`tealdeer`'s [default features](https://github.com/tealdeer-rs/tealdeer/blob/993a8e0232ef42c4d9935ff5598796b6e98bf213/Cargo.toml#L45-L47) are `rustls-with-webpki-roots` and `rustls-with-native-roots`, which means it uses bundled certificates. Build it with only the `rustls-with-native-roots` feature so it must use system certs.

[Debian uses the same approach](https://salsa.debian.org/rust-team/debcargo-conf/-/blob/master/src/tealdeer/debian/patches/use-native-tls.patch) of building with only the `rustls-with-native-roots` feature.

The feature still bundles webpki certificates, so [nix-cacert-scan](https://github.com/zimbatm/nix-cacert-scan) reports 115 roots. However, these bundled certs do not serve as a fallback based on this sanity test on x86_64-linux:
```
❯ SSL_CERT_FILE=/dev/null ./result/bin/tldr --update
Error: Could not update cache

Caused by:
    Could not download tldr pages from https://github.com/tldr-pages/tldr/releases/latest/download/tldr-pages.en_US.zip: Err(Rustls(General("No CA certificates were loaded from the system")))

Note: Update errors are often caused by unexpected or missing TLS certificates.
You are currently using the following TLS backend: rustls-with-native-roots
Try changing the updates.tls_backend setting in the config file, for example:

  [updates]
  tls_backend = "rustls-with-native-roots"

This build of tealdeer has support for the following options: rustls-with-native-roots
```
(I've also built this binary on darwin, but I couldn't find an easy way to do a similar test there since rustls-platform-verifier uses [macOS keychain certificates/Security.framework](https://github.com/rustls/rustls-platform-verifier#rustls-platform-verifier) and I didn't figure out how to mess with that :)).

I'm adding the backport label since the `rustls-with-native-roots` feature [is available on 1.8.1](https://github.com/tealdeer-rs/tealdeer/blob/v1.8.1/Cargo.toml#L53).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582486
base-commit: 02df1d5a96533720069653414b6c335703db6bfd
