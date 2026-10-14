From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] worktrunk: 0.74.0 -> 0.80.0
Date: Wed, 14 Oct 2026 18:50:15 +0000
Message-ID: <574096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574096
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the Worktrunk derivation to 0.80.0. The update bot has failed to update since 0.74.0 due to a test that fails in the update bot's environment. That test is sensitive to something in the environment (potentially the git version -- I couldn't verify). So, annoyingly it passes locally, but looking at [the logs](https://nixpkgs-update-logs.nixos.org/worktrunk/2026-10-05.log) it's clear what's failing in the update task:
```
thread 'git::repository::working_tree::tests::working_tree_diff_stats_with_untracked_reports_only_a_moves_line_delta' (13230) panicked at src/git/repository/working_tree.rs:1915:9:
assertion `left == right` failed
  left: "count: 6\nsize: 15\nin-pack: 0\npacks: 0\nsize-pack: 0\nprune-packable: 0\ngarbage: 0\nsize-garbage: 0"
 right: "count: 6\nsize: 11\nin-pack: 0\npacks: 0\nsize-pack: 0\nprune-packable: 0\ngarbage: 0\nsize-garbage: 0"
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    git::repository::working_tree::tests::working_tree_diff_stats_with_untracked_reports_only_a_moves_line_delta
```
In addition to bumping the version, this PR also skips that failing test. As a bonus, I was able to remove a stale test skip so it's net zero.

I also added myself as a maintainer. I use Worktrunk regularly on both x86-64 Linux and arm64 macOS so am invested in keeping this derivation up to date.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574096
base-commit: 36ee45f7d8d0e2eb6906c5e48164cafdaeaaaf2c
