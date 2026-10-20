From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gradle: use cacert for the google-api-client trust store
Date: Tue, 20 Oct 2026 22:27:54 +0000
Message-ID: <576575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576575
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gradle uses google-api-client 1.34.0 for gcs:// repositories and the GCS build cache. GcsClient calls GoogleNetHttpTransport.newTrustedTransport(). That method trusts only google.p12 from the jar (password notasecret). It does not use the JDK cacerts. The bundled list is from 2022 and does not get cacert updates, for example the eMudhra and Sectigo revocations.

Replace google.p12 with a PKCS12 store made from cacert. Remove google.jks, because no code reads it. The rewritten jar is reproducible.

Gradle's GCS transport (`GcsClient.create`) calls google-api-client 1.34.0 `GoogleNetHttpTransport.newTrustedTransport()`, which always loads the bundled `google.p12` (password "notasecret", 70 entries including AAA Certificate Services, no ISRG Root X1) and never the JDK cacerts.

Tested on x86_64-linux with a small Java program on Gradle's classpath that calls `newTrustedTransport()`: the old gradle reaches storage.googleapis.com but fails on letsencrypt.org (PKIX path building failed), which shows the JDK store is ignored; the new gradle 8 and 9 reach both. The new store loads with the same password on JDK 8, 17 and 25. `nix build --rebuild` gives an identical jar. A real `gcs://` repository was not tested (it needs GCP credentials).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576575
base-commit: e91ec48c59b2588e4858f4f3f022f62c7ee8d4bd
