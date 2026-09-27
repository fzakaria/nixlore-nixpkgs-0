From: "shinbunbun" <shinbunbun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] copybara: use jdk25_headless, add versionCheckHook
Date: Sun, 27 Sep 2026 03:17:00 +0000
Message-ID: <567325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567325
X-GitHub-Login: shinbunbun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

copybara has been broken since 20260831 (#559284): upstream moved to JDK 25
 ([google/copybara@f4d0e5c](https://github.com/google/copybara/commit/f4d0e5c8c0250502879a89e3749c9324b2adf0d7)) and ships a Java 25 jar since
[v20260824](https://github.com/google/copybara/releases/tag/v20260824), but the wrapper still uses JDK 21.

  ```
  java.lang.UnsupportedClassVersionError: ... class file version 69.0, this version of the Java Runtime only recognizes class file versions up to 65.0
  ```
  - Switch to `jdk25_headless`
  - Add `versionCheckHook` so a JDK mismatch fails the build next time
  - Take `meta.platforms` from the JDK (no platform that worked before is lost), drop the JDK from `buildInputs`
  - Add myself as maintainer

  The code changes and this description were drafted with Claude Code; I reviewed and tested them.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567325
base-commit: 28e8ebf3dfc606a6c5d5d1306faba133b19d8ef0
