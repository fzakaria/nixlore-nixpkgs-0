From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/yopass: init service
Date: Fri, 28 Aug 2026 03:54:32 +0000
Message-ID: <557242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557242
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a NixOS module `services.yopass` for [Yopass](https://yopass.se/) (the package itself landed in #551500), a secure way to share secrets, passwords and files.

yopass-server has no config file format — every flag documented in its [server-options docs](https://github.com/jhaals/yopass/blob/master/docs/server-options.md) has a 1:1 environment variable equivalent, so the module generates environment variables rather than a config file. All server settings go through a single freeform `settings` option keyed by the upstream environment variable name (`--oidc-issuer` is `OIDC_ISSUER`); booleans become `true`/`false`, numbers are stringified and lists are joined with commas, as upstream expects for `TRUSTED_PROXIES` and friends. Anything left unset keeps yopass-server's own default, except for two `lib.mkDefault`s: `ADDRESS = "127.0.0.1"` (it usually sits behind a reverse proxy) and `FILE_STORE_PATH = "/var/lib/yopass/files"` (upstream's `/tmp/yopass-files` would land on `PrivateTmp` and vanish on restart). So an empty `settings` runs a memcached-backed instance on `127.0.0.1:1337`. This keeps the module from having to track upstream's flag list, including the license-gated OIDC/branding/audit-log flags.

Options:
- `settings` — the freeform map described above. A `FILE_STORE_PATH` outside `/var/lib/yopass` is added to `ReadWritePaths` automatically (it has to exist and be writable by the service). The module doesn't own or create the storage backend, so if `DATABASE = "redis"` points at a local `services.redis.servers.<name>`, you need to add the matching `systemd.services.yopass.after` yourself (a named redis instance produces the unit `redis-<name>.service`, not `redis.service`, so this can't be inferred in general). Memcached's ordering is handled automatically, since nixpkgs' memcached module always uses the single unit name `memcached.service`.
- `environmentFile` (optional) — supplies secrets (`API_TOKEN`, `WEBHOOK_SECRET`, `LICENSE_KEY`, `OIDC_CLIENT_SECRET`, `OIDC_SESSION_KEY`) via a systemd `EnvironmentFile`, keeping them out of the world-readable Nix store.
- `package` — the usual. The service runs with `DynamicUser = true` and `StateDirectory = "yopass"`, so there are no `user`/`group` options and no static account.

The package gains `passthru.tests = nixosTests.yopass;`, so `yopass.tests.memcached` and `yopass.tests.redis` are picked up by tools that build a package's tests.

Includes a NixOS test in `nixos/tests/web-apps/yopass.nix` with one variant per storage backend (memcached, redis). Each variant does a real functional round-trip through the actual `yopass` CLI (create a secret, decrypt it back) rather than hand-guessing the HTTP API.

> Disclosure: this pull request summary was drafted with assistance from Claude Code (Claude Sonnet 5 / Fable 5). All changes were reviewed and tested by me, and the commit carries an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/557242
base-commit: 2039d2e7245ce6b6721a0148550deda01668ef58
