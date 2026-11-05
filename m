From: "mykiwi" <mykiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frankenphp: 1.13.4 -> 1.13.5
Date: Thu, 05 Nov 2026 12:49:38 +0000
Message-ID: <583602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583602
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/php/frankenphp/releases/tag/v1.13.5

1.13.5 is a security release fixing 17 advisories (1 high, 11 medium, 5 low). It also upgrades the bundled Caddy to 2.11.9 (security fixes in Caddy itself) and Mercure to 1.1.6.

- Fixes GHSA-j99q-3wr8-xj43 (high, `php_server`: a non-PHP file such as `/uploads/photos.php.php/avatar.jpg` could be run as PHP)
- Fixes GHSA-jvmv-5538-pqpg
- Fixes GHSA-2725-rh2w-9j9w
- Fixes GHSA-j45x-h238-h4xx
- Fixes GHSA-5359-vg53-5464
- Fixes GHSA-q6vv-3p75-53wr
- Fixes GHSA-2x4j-r638-wxff
- Fixes GHSA-388m-835f-7723
- Fixes GHSA-g7pw-whv8-97j7
- Fixes GHSA-v7hf-4gqv-hf8p
- Fixes GHSA-8qcf-v46r-g2mc
- Fixes GHSA-j2f3-wxf2-8qgv
- Fixes GHSA-xh92-4p94-ch7x
- Fixes GHSA-hfxc-999w-mp67
- Fixes GHSA-g9v4-rp77-rv76
- Fixes GHSA-cp2q-fc46-38f5
- Fixes GHSA-28vm-87fh-3px5

Upstream flags one small breaking change in worker mode: between requests, only state built from the HTTP request is reset now. `error_get_last()`, libxml errors, `strtok()` and `http_get_last_response_headers()` persist across requests again, the same way userland state does.

The package change is only the version and hash bump. Go 1.27.3 (needed by `caddy/go.mod`) is already in nixpkgs.

Tested on x86_64-linux: `frankenphp version` reports `FrankenPHP 1.13.5 PHP 8.5.12 Caddy v2.11.9`, `frankenphp php-server` serves a PHP page (with the new `$_SERVER['SERVER_ADDR']` populated), and `passthru.tests.phpinfo` builds.

This PR was prepared with Claude Code (Claude Opus 5.5), disclosed in the commit's `Assisted-by:` trailer, and reviewed by me.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583602
base-commit: ff592cee68084c8a07cfbecbe08939a580ab2054
