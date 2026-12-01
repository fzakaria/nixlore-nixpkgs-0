From: "CharliePrm88" <CharliePrm88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] intellij-idea-oss: 2026.1.5.2 -> 2026.3.0.1 and pycharm-oss: 2026.1.5.2 -> 2026.3.0.2
Date: Tue, 01 Dec 2026 07:44:49 +0000
Message-ID: <595990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595990
X-GitHub-Login: CharliePrm88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR initially aimed to update Intellij Idea OSS to latest version. While updating, pycharm use the same  packages `mkJetBrainsSource (source/build.nix)` so it was mandatory to updated also pycharm-oss.

## Things done
- Update IntelliJ IDEA OSS from `2026.1.5.2` to `2026.3.0.1` and PyCharm OSS from `2026.1.5.2` to `2026.3.0.2`.
- Both IDEs use the shared `mkJetBrainsSource` builder in `source/build.nix`, including the same build logic and patch set. They therefore need to be updated together.
- Starting with version 2026.2, upstream moved its build system to Bazel and disabled JPS compilation. The Nixpkgs source build still relies on JPS, so this PR restores JPS compilation for the 2026.3 (263) sources.
- The JPS-related changes are:
  - `restore-jps-compilation.patch`: restores the JPS compilation paths that upstream had disabled.
  - `fix-jps-model.py`: repairs the generated IntelliJ project model and Kotlin module configuration so JPS can compile the 263 sources, including the required Fleet compiler plugins.
  - `move-secondary-java-classes.patch`: moves secondary top-level Java classes and interfaces into separate source files, which is needed for the restored JPS compilation.
  - `jps-bootstrap-no-runtime-download.patch`: prevents the JPS bootstrap process from downloading a separate runtime; the build uses the JDK provided by Nix.
- The build uses Kotlin `2.4.21-RC` and JDK 25.
- `libwebp` and `libghostty-vt` are fetched as prebuilt upstream binaries. JCEF is obtained from the JetBrains Runtime (JBR) distribution.
- The source updater now uses the JetBrains build number when resolving the IntelliJ Community and Android source tags, rather than using the marketing version.
- This also addresses NIXPKGS-2026-2269 and removes the stale `knownVulnerabilities` note on master stating that IDEA OSS was not receiving updates because upstream had moved to Bazel.
- Changelog: [JetBrains IDEs 2026.3](https://www.jetbrains.com/ides/whatsnew/2026-3/).

### Intellij IDEA functional test done:

1. Open IDE;
2. Open an existing project;
3. Update a plugin;
4. Install a new plugin;
5. Reboot IDE;
6. Build a project with Maven;
7. Start a Spring-Boot Application;

### Pycharm OSS - due that I don't use it:

1. Open IDE;
2. Update a plugin;
3. Install a new plugin;
4. Reboot Ide.

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy]. Assisted-by Claude Opus 5.5.
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/595990
base-commit: 5e3f2dc9530617ffe09452867a04696b721d1581
