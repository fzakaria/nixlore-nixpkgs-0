From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rustdesk-flutter: 1.5.0 -> 1.5.4, add updateScript
Date: Fri, 13 Nov 2026 16:02:13 +0000
Message-ID: <587741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587741
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds passthru.updateScript via nix-update-script, so the package version, src hash and cargoDeps vendor hash are bumped automatically.

The update script only covers the mechanical part. Two things are intentionally left to a manual pass:

- pubspec.lock.json and git-hashes.json. These are not copies of upstream's flutter/pubspec.lock: that file lacks the SDK-provided packages (flutter_test, fake_async, leak_tracker*, vm_service, posix) which the nixpkgs Flutter builder requires, and it pins older hosted versions than the pinned SDK (flutter329) provides. Regenerating them requires running flutter pub get against the pinned SDK with Dart's CA setup, followed by dart.fetchGitHashesScript, and the result is a build input that only a full build can validate — too fragile to run inside an update script. So: if upstream's dependency declarations in flutter/pubspec.yaml changed, regenerate both files by hand.
- the flutter_rust_bridge_codegen version (currently 1.80.1), which is read from rustdesk's .github/workflows/bridge.yml. Bump it manually if upstream changes it.

Tested with nix-shell maintainers/scripts/update.nix --argstr package rustdesk-flutter (correctly detects the current version) and nix-instantiate -A rustdesk-flutter, which yields the same derivation as before, since passthru does not affect the build.

Also replaces the hardcoded version in two comments with a {version} placeholder so they no longer need editing on every bump.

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587741
base-commit: 1a2907d8ca13949c1bfc8e29ac415487c7e5cd78
