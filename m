From: "andreszb" <andreszb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dynacat: init module
Date: Fri, 18 Sep 2026 01:32:35 +0000
Message-ID: <564403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564403
X-GitHub-Login: andreszb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `services.dynacat`. I packaged Dynacat in #562771 and this is the follow-up PR with the matching NixOS module.

Since [Dynacat](https://github.com/Panonim/dynacat) is a fork of [Glance](https://github.com/glanceapp/glance), this module is heavily based on the existing [glance.nix](https://github.com/NixOS/nixpkgs/blob/9e597d73df3d79c9936c4824c99ca1031b17382d/nixos/modules/services/web-apps/glance.nix). A new module is needed rather than reusing Glance's because:
- Some settings differ such as assets-path, cache-dir, db-path and allow-editing which don't exist in Glance.
- Users may want to run both dashboards.
- Dynacat resolves its OIDC endpoints at startup and won't start at all if the issuer is unreachable, so the unit orders on `network-online.target` rather than following Glance n`etwork.target`.
- The config schemas match today but may diverge in the future.

Here's a diff of glance.nix vs dynacat.nix: [https://www.diffchecker.com/jwQtNXQc/](https://www.diffchecker.com/jwQtNXQc/)

It is important to note that Dynacat's default config is to `allow-editing` set to True but this module changed that to False. The NixOS config is regenerated on every start, meaning editor changes don't survive a restart anyways and if the user has not configured an `auth` section anyone who can reach the port could rewrite the config. Enabling editing requires an explicit flip to True to acknowledge their edits would be lost after restart. There's precedent on other modules such as home assistant.

Added a test that covers a defaults-only start, secret substitution, and the editor being off by default and on when enabled.

**Assisted-by: Claude Code (Claude Opus 5)**

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [X] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564403
base-commit: 3b82936be60d97b515ae617fe513c692de786ae1
