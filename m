From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sat, 25 Jul 2026 06:53:54 +0000
Message-ID: <545516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to cleanup `plenary-nvim` dependencies and noticed alot of uses in `overrides.nix` to workaround #394939.

This PR adds transitive Vim plugin dependencies to the nvim require check environment.

Previously, only direct plugins in `dependencies` and `checkInputs` were added to Nvim runtimepath during checks. If plugin `A` depends on plugin `B`, which depends on plugin `C`, plugin `C` will be missing from plugin `A`'s check environment.

The check environment now recursively finds runtime `dependencies` and filtered Vim plugins in `checkInputs`.

I plan to remove the existing transitive dependency workarounds in e.g. `overrides.nix` that will no longer be needed in a follow up PR.

Closes #394939, and resolves the plugin dependency portion of #352742 (transitive `requiredLuaModules` handling remains unfixed)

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545516
base-commit: 9adf91479146ac4a4e674478d4e4720499724385
