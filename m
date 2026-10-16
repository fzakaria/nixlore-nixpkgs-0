From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] portmaster: only update to stable GitHub releases
Date: Fri, 16 Oct 2026 09:09:59 +0000
Message-ID: <574771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574771
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream creates tags without a release (v2.2.2, v2.2.4) and re-points the tags of staging pre-releases after publishing them (v2.2.3, v2.2.5).

The update script picked up the unreleased v2.2.4 (#574182) and would propose the v2.2.5 staging pre-release next (which could change again). `--use-github-releases` queries the releases API instead, which skips both bare tags and pre-releases. This only changes `passthru.updateScript`, so nothing is rebuilt.

master stays on 2.2.4 (fixes only, no known regressions). Until upstream marks 2.2.5 (or 2.2.4) as stable, r-ryantm might propose `portmaster: 2.2.4 -> 2.2.3`. Please don't merge those.

Testing:
- The update command evaluates to `nix-update --use-github-releases --subpackage portmasterUI --subpackage portmasterDesktop`.
- With nix-update 1.16.0 from this branch, the default picks `v2.2.5` and the flag picks `v2.2.3`.
- The derivations are unchanged (all outputs are already on cache.nixos.org); rebuilt locally on x86_64-linux.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574771
base-commit: 82cdcd50726c7b2362d143c5fbebc967b8824507
