From: "jonstacks" <jonstacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: fix plugin.yaml for 1.1.0 platformCommand
Date: Tue, 02 Jun 2026 18:46:43 +0000
Message-ID: <527250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527250
X-GitHub-Login: jonstacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Why

https://github.com/NixOS/nixpkgs/pull/518852 updated helm-unittest from 1.0.3 to 1.1.0. https://github.com/helm-unittest/helm-unittest/commit/e46ab94f70d7a015b55f0a710329692ad187903d#diff-d55bf51ed4d80c9c0eef853d64823da5d91fad2e860465f50b40c355fd307afaL6-R27 changed the format of plugin.yaml and the helm-unittest plugin now fails with:
```
Error: fork/exec /nix/store/wp20xdgl7z0p9la5am2nngv8p7l064cd-helm-plugins/helm-unittest/untt-linux-amd64: no such file or directory
```
## AI Disclosure

I used AI in investigating and fixing this issue. It also helped create the commit message for me.

## Things done

1.1.0 replaced the single `command` field in plugin.yaml with a `platformCommand` map of pre-built platform-specific binary names (e.g. untt-linux-amd64), and similarly replaced `hooks` with `platformHooks`. The nixpkgs derivation builds from source and installs a single `untt` binary, so the pre-built paths never exist and helm cannot locate the plugin entrypoint.

Fix postPatch to use yq to strip both platformCommand and platformHooks and inject a plain `command: "$HELM_PLUGIN_DIR/untt"` that matches our source-built binary. Move yq-go from nativeCheckInputs to nativeBuildInputs so it is available during the patch phase.

Assisted-by: Claude Sonnet 4.6

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/527250
base-commit: 3cdc8d1165a768c020acfead666b09cb147f6d89
