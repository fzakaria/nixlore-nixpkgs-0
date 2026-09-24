From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php85: 8.5.10 -> 8.5.11
Date: Thu, 24 Sep 2026 17:53:33 +0000
Message-ID: <566591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566591
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update PHP 8.5 to 8.5.11. [Upstream changelog](https://www.php.net/ChangeLog-8.php#8.5.11).

Validation on x86_64-linux:

- PHP builds; CLI, CGI, and FPM report 8.5.11. CLI checks for JSON, OpenSSL, PDO MySQL/PostgreSQL/SQLite, and OPcache pass.
- All five package tests pass, including an explicit run with `php = pkgs.php85` because `php85.tests.package` uses the default PHP version.
- All four NixOS integration tests pass on commit `b3151ec88356`: PHP-FPM with nginx, modular PHP-FPM with nginx, Apache httpd, and PCRE JIT. Ran `nix-build -A php85.tests.nixos --no-out-link` after enabling `auto-allocate-uids`, `cgroups`, and `uid-range` on the builder.
- `nixpkgs-review rev HEAD --no-shell --print-result --remote upstream --branch master` (4.0.0): 118 packages built, one failed, seven marked broken and skipped.
- The failure is `php85Extensions.event`: `bufferevent_openssl_get_ssl not found in event_openssl library`. Running `nix-build -A php85Extensions.event --no-out-link` on unchanged upstream `697b1ebce8ca` (PHP 8.5.10) reproduces the same error.
- Already-marked-broken skips: `couchbase`, `igbinary`, `memcache`, `parallel`, `pdo_sqlsrv`, `phalcon`, and `swoole` under `php85Extensions`.

Created with `nixpkgs-update`; validation and this PR description were assisted by OpenAI Codex (GPT-6).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566591
base-commit: f67f741222134d48f15c7885381696bdaea27ef3
