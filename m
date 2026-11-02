From: "mykiwi" <mykiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-26.05] frankenphp: 1.12.7 -> 1.13.5
Date: Mon, 02 Nov 2026 14:32:49 +0000
Message-ID: <582254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582254
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security backport of frankenphp to release-26.05, as requested in #581816. Now also carries 1.13.5 (#583602).

Cherry-picked from master (`-x`):
- 7b408c0bb105 frankenphp: 1.12.7 -> 1.13.2 (#577351)
- 697658ef3371 frankenphp: 1.13.2 -> 1.13.4 (#581816)
- 0f9bdcb13c42 frankenphp: 1.13.4 -> 1.13.5 (#583602)

All picks applied cleanly. 1.13.2 was never backported, so it is included here.

Fixes (1.13.2 – 1.13.4):
- GHSA-6q3j-62j9-f9hh
- GHSA-fq24-r53r-xcx3
- GHSA-ccgp-ch9h-533f
- GHSA-4gfw-9v29-gp9h
- GHSA-5f4m-ff4w-g458
- GHSA-rgpj-f2qx-xwhf
- GHSA-cm3q-jw2q-9rh5
- GHSA-8386-64gm-3m8q
- GHSA-pmvg-8483-mw84
- GHSA-h764-4wh7-m7j2
- GHSA-x6j6-qv7w-fq3c

Fixes (1.13.5, https://github.com/php/frankenphp/releases/tag/v1.13.5):
- GHSA-j99q-3wr8-xj43 (high, `php_server`: a non-PHP file such as `/uploads/photos.php.php/avatar.jpg` could be run as PHP)
- GHSA-jvmv-5538-pqpg
- GHSA-2725-rh2w-9j9w
- GHSA-j45x-h238-h4xx
- GHSA-5359-vg53-5464
- GHSA-q6vv-3p75-53wr
- GHSA-2x4j-r638-wxff
- GHSA-388m-835f-7723
- GHSA-g7pw-whv8-97j7
- GHSA-v7hf-4gqv-hf8p
- GHSA-8qcf-v46r-g2mc
- GHSA-j2f3-wxf2-8qgv
- GHSA-xh92-4p94-ch7x
- GHSA-hfxc-999w-mp67
- GHSA-g9v4-rp77-rv76
- GHSA-cp2q-fc46-38f5
- GHSA-28vm-87fh-3px5

1.13.5 also bumps the bundled Caddy to 2.11.9 (security fixes in Caddy itself). Upstream flags one small breaking change in worker mode: between requests, only state built from the HTTP request is reset now. `error_get_last()`, libxml errors, `strtok()` and `http_get_last_response_headers()` persist across requests again, the same way userland state does.

Packaging changes carried over from master: switch to `buildGo127Module` (already available on 26.05, Go 1.27.3 as needed by 1.13.5) and `pkg-config` is now needed on all platforms.

Tested on x86_64-linux against release-26.05: `frankenphp version` reports `FrankenPHP 1.13.5 PHP 8.4.27 Caddy v2.11.9`, `frankenphp php-server` serves a PHP page, and `passthru.tests.phpinfo` builds.

This PR was prepared with Claude Code (Claude Opus 5.5), disclosed in the commits' `Assisted-by:` trailers, and reviewed by me.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/582254
base-commit: 57f1c8965649ce5bcac5118a0d2e41f1fbdc56e5
