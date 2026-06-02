From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Tue, 02 Jun 2026 09:07:03 +0000
Message-ID: <527061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`maven.buildMavenPackage` stores a package's Maven dependencies in a fixed-output derivation (`fetchedMavenDeps`). That FOD also captures the versions of the core plugins that Maven binds implicitly when a project does not pin them. Because the store path of a FOD depends only on `mvnHash`, bumping Maven reuses the old dependency repository, but the new Maven then requests newer implicit plugin versions that are missing from it, so the offline build fails to resolve them. This is the breakage tracked in #497416 (for example `kotlin-interactive-shell` failing with `maven-resources-plugin:3.4.0 has not been downloaded`).

This PR captures the implicitly bound plugins once per Maven version in a separate derivation, `maven.defaultPluginsRepo`, and merges it into the build-time local repository during the main build phase of `buildMavenPackage`. Because the merge happens outside the FOD, upgrading Maven no longer requires recomputing every package's `mvnHash`. Only the single `defaultPluginsRepo` hash changes, alongside the Maven version, and it is kept in sync by the new update script.

The idea of capturing the default plugins in a separate per-Maven-version repository is due to @msgilligan (Sean Gilligan); this PR implements it.

Details:

- The plugin coordinates are extracted from the Maven distribution itself (the lifecycle bindings in `maven-core` and the super POM's `pluginManagement`), so they always match the packaged Maven version.
- The merge is enabled by default and can be disabled per package with `useDefaultMavenPlugins = false`.
- `update.sh` discovers the latest 3.x release from the upstream git tags, because Maven's `mirror://apache` source is not a version source `nix-update` can read, and updates the version, `src` hash and `defaultPluginsRepo` hash in a single run.
- A regression test, `maven.tests.defaultPlugins`, checks that the core lifecycle plugins resolve in `defaultPluginsRepo`.
- The "Stable Maven plugins" section of the manual is updated to describe the new behaviour.

Verification: with Maven bumped to 3.9.16, `kotlin-interactive-shell` fails to build on master with the plugin resolution error above, and builds successfully with this change without changing its `mvnHash`.

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527061
base-commit: 214bd8ab97ca0233e15b44f2aaf879b8f0298fb4
