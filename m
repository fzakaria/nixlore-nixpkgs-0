From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] prometheus-bind-exporter: 0.7.0 -> 0.8.0, bind: add json_c support
Date: Thu, 12 Feb 2026 00:20:19 +0000
Message-ID: <489588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489588
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Updates prometheus-bind-exporter to 0.8.0. This requires adding `json_c` to BIND for JSON statistics support, updating the NixOS module options, and fixing the test.

Closes #354165

### Commits

1. **bind: add json_c for JSON statistics channel support**
   - bind_exporter 0.8.0 defaults to JSON stats, requiring BIND to have json-c support
   - Without this, BIND returns 404 for `/json/v1/server` requests

2. **prometheus-bind-exporter: 0.7.0 -> 0.8.0**
   - https://github.com/prometheus-community/bind_exporter/releases/tag/v0.8.0
   - [CHANGE] Drop XML statistics v2 support
   - [CHANGE] Deprecate collection of task stats by default
   - [CHANGE] Update logging library
   - [ENHANCEMENT] Add metric `rpz_rewrites`
   - [BUGFIX] Make log level configurable via command-line flag

3. **nixos/prometheus-exporters/bind: update for bind_exporter 0.8.0**
   - Change default `bindVersion` from `auto` to `json` (new upstream default)
   - Add `json` and `xml` to `bindVersion` enum options
   - Remove deprecated `xml.v2` option (dropped in 0.8.0)

4. **nixosTests.prometheus-exporters.bind: check bind_up metric**
   - Check `bind_up 1` instead of `bind_query_recursions_total 0`
   - The latter is not emitted when there are no recursive queries

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489588
base-commit: 8b547f602592cef86106e8f6f5f89d9c95549bb8
