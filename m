From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] casdoor: init at 4.27.1, add nixos module
Date: Wed, 04 Nov 2026 04:51:26 +0000
Message-ID: <582989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582989
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Casdoor is an open-source, self-hosted identity and access management platform. It speaks OAuth 2.0, OIDC, SAML 2.0, CAS, LDAP, SCIM 2.0 and WebAuthn and ships a web console for managing organizations, applications, users and providers.

The application is split into a Go backend and a React/Vite frontend. Both are built here: the frontend with yarn and Node.js, the backend with buildGoModule. The web console is copied into the Go source tree before the backend is built, because Casdoor serves it from disk relative to its working directory.

All database drivers Casdoor uses, including SQLite, are pure Go, so the binary is built with CGO disabled and links statically, the same way upstream's own build.sh and Dockerfile do it.

The upstream sample configuration is adjusted to use SQLite instead of a MySQL server on localhost and to run in production mode.

Since Casdoor resolves its frontend, its Swagger UI and its configuration file relative to the working directory, and writes its database, logs and uploads there as well, the wrapper script creates a writable runtime directory and symlinks the read-only parts from the store into it.

NixOS module (services.casdoor):
- Runs the server under systemd with a dedicated system user, a StateDirectory and the usual hardening (ProtectSystem=strict, PrivateTmp, PrivateDevices, ProtectHome, RestrictNamespaces, RestrictRealtime, RestrictSUIDSGID, MemoryDenyWriteExecute, UMask=0077).
- The database driver, connection string, Redis endpoint, session lifetime, language, demo mode, initial data file and the LDAP and RADIUS listener ports are exposed as typed options.
- The "createDatabase" flag is only passed for the MySQL and PostgreSQL drivers, because SQLite and SQL Server do not support "CREATE DATABASE" and the server would panic on startup.
- The LDAP, LDAPS and RADIUS listeners are started by Casdoor itself and are not opened by openFirewall, which only opens the HTTP port.
- Secrets can be passed via environmentFile instead of the Nix store. The connection string can be set there as well, so that a database password does not have to end up in the store; the module accepts the environment file as a source for it, because Casdoor reads its configuration from the environment first.

The casdoor-cli package is the command line interface for the same platform. It talks to a Casdoor server over its API using the casdoor-go-sdk, so it can log in with a browser, with a password or with client credentials and then list, get, create, update and delete every Casdoor object from the terminal or from scripts and CI.

Upstream builds the CLI binary as "casdoor", which would collide with the binary of the casdoor server package, so it is renamed to "casdoor-cli" to match the package name.

Maintainer addition: I'm a first-time maintainer; the "ser" entry is included in this commit.

Update: bumped `casdoor` package from `4.26.0` to `4.27.1` (v4.27.1 bugfix release: IP parsing, RADIUS accounting, SAML message decoding, owner parsing of batch requests, session checks, yarn.lock altcha entry fix). Updated source, frontend yarn deps, and Go vendor hashes accordingly.
- Changelog: https://github.com/casdoor/casdoor/releases/tag/v4.27.1

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582989
base-commit: beb47986f4b16b54c0bfd80029fd234beb480816
