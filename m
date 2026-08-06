From: "zdrng" <zdrng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Vineflower init
Date: Thu, 06 Aug 2026 22:52:55 +0000
Message-ID: <550026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550026
X-GitHub-Login: zdrng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Vineflower](https://vineflower.org/), a modern general-purpose JVM
language decompiler. It is a fork of [Fernflower](https://github.com/jetBrains/fernflower). 

Built from source with Gradle. Three things worth flagging for review:

- `gradleBuildTask = "allJar"` — the default `jar` task produces the *slim*
  variant. `allJar` is the full jar with plugins bundled into
  `META-INF/plugins/`; verified all three (`idea-not-null`, `kotlin`,
  `variable-renaming`) are present in the output.
- `env.GITHUB_ACTIONS = "true"` — upstream's `build.gradle` appends `+local` to
  the version when that variable is unset, which would otherwise leak into both
  the jar filename and the manifest.
- `doCheck = false` — the test suite compiles its test data against the JDK 8,
  9, 11, 16, 21 and 25 toolchains, which can't be provisioned offline. The
  default `nixDownloadDeps` update task hit the same wall, so `gradleUpdateScript`
  runs `gradle allJar` instead and the lockfile records only what the build
  actually needs.

Functionality verified by compiling a Java class and decompiling the resulting
`.class` file back to correct source. `versionCheckHook` uses `--help` rather
than `--version`, as upstream has no `--version` flag but prints the version in
the `--help` banner.

Disclosure: this contribution was produced with the assistance of Claude Code
(Claude Opus 5). I reviewed the package definition and verified its behaviour
myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/550026
base-commit: 70a9c9eeda59b146162b2718047e4d37ce0b0143
