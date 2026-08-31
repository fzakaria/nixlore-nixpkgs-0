From: "lPhiNix" <lPhiNix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atlauncher-bin: init at 3.4.41.2
Date: Mon, 31 Aug 2026 15:36:54 +0000
Message-ID: <558450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558450
X-GitHub-Login: lPhiNix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `atlauncher-bin`, a new package distributing the official prebuilt ATLauncher jar from GitHub releases.

The existing `atlauncher` package builds the launcher from source (Gradle `shadowJar`). ATLauncher's API (`api.atlauncher.com/v2/graphql`) returns **HTTP 403** for any launcher whose jar SHA-1 (sent in the `User-Agent`) isn't an official release, so the source-built jar is always rejected. Every `/v2/graphql` call fails: news tab, loader version dropdowns, installing packs.

Reported in #536972 (open) and #396123.

## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558450
base-commit: 8aea7d0e7f9b91ae60d98c1411b1169aa0da7929
