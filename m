From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjdk: generate cacerts from cacert for JDK 11+
Date: Tue, 20 Oct 2026 19:27:17 +0000
Message-ID: <576518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576518
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JDK 8 already builds its cacerts from cacert. JDK 11 and later shipped the CA list that comes with the OpenJDK source. That list does not get the cacert updates, for example the removal of distrusted roots.

Generate the keystore with the bootstrap keytool before configure and give it to --with-cacerts-file. The file goes into the java.base jmod, so jlink images such as jre_minimal also use it.

Write a PKCS12 store without a password, like upstream. The JDK opens cacerts without a password, so it cannot read certificates that a password protects.

Closes: https://github.com/NixOS/nixpkgs/issues/210241
Related to: https://github.com/NixOS/nixpkgs/issues/576485
Related to: https://github.com/NixOS/nixpkgs/issues/576543

This reverses 5a53b98248d7 ("openjdk10: Use included cacerts", 2018). That commit gave no reason. Since then the bundled list has gone stale between JDK releases, and the eMudhra distrust shows the cost: the JDK 11+ store still holds `emSign ECC Root CA - G3` and `AAA Certificate Services`.

Tested on x86_64-linux with `openjdk21_headless` (same diff on master):
- `keytool -list -cacerts` opens without a password: PKCS12, 118 entries. Their SHA-256 fingerprints match the 118 server-auth roots of cacert 3.131.1. AAA (email trust only in cacert) and emSign ECC Root CA - G3 are gone.
- A jlink minimal JRE gets a byte-identical `lib/security/cacerts`.
- HTTPS to github.com works with the default store; with `JAVAX_NET_SSL_TRUSTSTORE` set to a store without the needed root it fails with "PKIX path building failed".
- `openjdk11`, `openjdk17_headless`, `openjdk21`, `openjdk25` and `jre_minimal` instantiate on staging.

Note: the cacerts format cannot carry the NSS "distrust after" dates, so those are lost, as they already are for JDK 8.

Assisted-by: Claude Code (claude-opus-5)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576518
base-commit: c4f353ac4a4179840c3f196a33b02053958a3f1d
