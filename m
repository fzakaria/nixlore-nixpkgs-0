From: "StealthBadger747" <StealthBadger747@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] headplane: 0.6.1 -> 0.6.2
Date: Fri, 01 May 2026 05:03:11 +0000
Message-ID: <515299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515299
X-GitHub-Login: StealthBadger747
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #398667.

Changelog: https://github.com/tale/headplane/releases/tag/v0.6.2

Updates `headplane` and `headplane-agent` to 0.6.2.

This also updates the NixOS module for the 0.6.2 configuration schema:

- adds new server options such as `base_url`, `cookie_max_age`, and `cookie_domain`
- adds/adjusts OIDC options for 0.6.2, including `enabled`, `use_pkce`, and nullable `token_endpoint_auth_method`
- keeps upstream-accepted deprecated options functional with NixOS warnings: `oidc.redirect_uri`, `oidc.user_storage_file`, `oidc.strict_validation`, and `integration.agent.cache_ttl`
- avoids exposing unsupported 0.6.2 config keys such as `server.info_secret_path` and unsupported OIDC logout/claim options
- adds `nixosTests.headplane`
- exposes `headplane-agent` and the NixOS test under `headplane.passthru`

Additionally I have tested this release by deploying it on my server.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/515299
base-commit: 1d027c9224414872482c3768d05975aa3d622050
