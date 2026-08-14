From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] forgejo-mcp: 2.30.2 -> 2.33.0
Date: Fri, 14 Aug 2026 17:27:59 +0000
Message-ID: <552716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552716
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #551750.

Upstream has moved from `codeberg.org/goern/forgejo-mcp` — now a read-only mirror that will receive no further releases — to https://git.b4mad.industries/agentic-forges/forgejo-mcp. This points `src`, `homepage` and `changelog` at the new forge and updates to the latest release, which is only available there.

Changelog: https://git.b4mad.industries/agentic-forges/forgejo-mcp/src/tag/v2.33.0/CHANGELOG.md

Notes for review:

- The new Forgejo instance has source-archive downloads intentionally disabled (web and `refs/tags` archive URLs return 404), so `fetchFromForgejo`/`fetchFromGitea` cannot be used — the package now fetches via plain git (`fetchgit`), with a comment in the package explaining why. Side benefit: git-based fetching is immune to the known Gitea/Forgejo tarball hash-instability across server upgrades.
- `nix-update` (and thus presumably r-ryantm) updated the version but silently failed to refresh the hashes for this fetcher change; hashes were computed via `nix-prefetch-git` and a vendorHash TOFU build. Future automated bumps may need an eye kept on them.
- Dropped the "(specifically Codeberg.org)" wording from `longDescription`, which no longer applies.

cc @malikwirin — you offered to review if someone opened the PR (thanks!).

**AI disclosure** (per the [automation/AI policy]): this change was prepared with Claude Code (Claude Fable 5), verified by a local `nix-build -A forgejo-mcp` (versionCheckHook passes, binary reports 2.33.0, `--help` works), reviewed and submitted by me.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`. (versionCheckHook)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/552716
base-commit: 0051676c93395a0a3d9d404e5e55483390714518
