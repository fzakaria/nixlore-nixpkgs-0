From: "KiKoS0" <KiKoS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inngest: use upstream release binaries
Date: Sat, 29 Aug 2026 23:02:17 +0000
Message-ID: <557842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557842
X-GitHub-Login: KiKoS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inngest is licensed under the SSPL and therefore is not built by the official
Nixpkgs cache. Users consequently have to build the Go application and its
large pnpm frontend dependency graph locally. The pnpm dependency set is
approximately 1.8 GiB, making installation slow and inconvenient, whereas the
official release archive is approximately 30 MiB.

This changes the package to install Inngest's official release binaries.
Nixpkgs already packages upstream binaries under a range of licensing models:

- [`mongodb-ce`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mo/mongodb-ce/package.nix) (SSPL, source-available)
- [`mongodb-compass`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mo/mongodb-compass/package.nix) (SSPL, source-available)
- [`boundary`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bo/boundary/package.nix) (BSL-1.1, source-available)
- [`elasticsearch7`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/search/elasticsearch/7.x.nix) (Elastic-2.0, source-available)
- [`tigerbeetle`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ti/tigerbeetle/package.nix) (Apache-2.0, open source)
- [`bun`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bu/bun/package.nix) (MIT/LGPL-2.1, open source)
- [`claude-code`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cl/claude-code/package.nix) (unfree, source unavailable)
- [`amp-cli`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/am/amp-cli/package.nix) (unfree, source unavailable)

Inngest intends to [transition to Apache-2.0](https://github.com/inngest/inngest/blob/main/LICENSE.md).
Once that happens, we intend to return the package to a source build, allowing
it to be distributed by the official Nixpkgs cache.


Assisted by Amp (GPT-5.6).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557842
base-commit: 626ec2d393dc9e86829c08442b876e0674c8cd7d
