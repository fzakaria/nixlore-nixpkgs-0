From: "ashsystems" <ashsystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] discourse: 2026.7.1 -> 2026.8.0
Date: Wed, 26 Aug 2026 14:53:20 +0000
Message-ID: <556752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556752
X-GitHub-Login: ashsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fairly small changes in this update, both in discourse and nix package. Sadly it still required some manual fixes, as it seems discourse has been doing a lot of refactoring.

Something to note is that this takes the package off the ESR version, without providing an ESR alternative. Is this something that people care about? Or was the package only stuck on the last ESR, v2026.1.x, because it was unable to be updated?

Changes in discourse: [official changelog](https://releases.discourse.org/changelog/custom?end=v2026.8.0&start=v2026.7.1) - including 8 security fixes.

Changes to the package:
- updated safe_exec patch (no change in function but surrounding code in module changed)
- replace prebuild-asset-processor patch with one that covers all uses of the newly introduced PrecompiledBundle
- fix update.py which was broken by the changes (affecting?) fetchPnpnDeps which require the hash to be set to an empty string to get the correct hash in the output.
- automated update to version of main package and plugins (discourse-prometheus) with update.py

Testing status: all nixpkgs/nixos tests pass, and I'm running the updated version on my server with no issues.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556752
base-commit: 20b1ddd1aa5ace70c9468305030aa4f9ef79671b
