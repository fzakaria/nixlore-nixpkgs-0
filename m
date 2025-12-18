From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] keycloak: add plugin, updates, and support for Unix socket auth
Date: Thu, 18 Dec 2025 23:39:37 +0000
Message-ID: <472219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Plugins

* Adds the [keycloak-remember-me-authenticator](https://github.com/Herdo/keycloak-remember-me-authenticator) plugin for Keycloak. This plugin enables "Remember Me" functionality for users logging in via identity providers which don't natively support the Remember Me flag.
* Updates the `keycloak-magic-link`, `keycloak-discord`, `keycloak-metrics-spi`, and `scim-keycloak-user-storage-spi` plugins
  * For `keycloak-discord` in particular, we switch from downloading the jar to building from source with maven (for consistency with the other plugins).
  * `scim-keycloak-user-storage-spi` updated from an unstable version to a stable version.
  * (I believe) `keycloak-metrics-spi` incorrectly had `platforms = lib.platforms.linux;`, so that line is removed.
* Adds the junixsocket-common, junixsocket-native-common plugins, which are needed for Unix socket authentication (peer auth).

### Module

* When using Unix sockets, constructs a custom JDBC URL and uses that instead. Describes how to use Unix socket auth in the docs.
* Makes `services.keycloak.database.passwordFile` optional when using Unix sockets. When `database.host` is a path (e.g., `/run/postgresql`), PostgreSQL doesn't require a password. This supports the pattern of using `ensureUsers` with `ensureDBOwnership` and peer auth for local PostgreSQL connections.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472219
base-commit: 8a5613be5c32e5ca0b8a20afdf644c69c6080fc0
