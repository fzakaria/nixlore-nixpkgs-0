From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] forgejo-mcp: 3.0.1 -> 3.2.0
Date: Wed, 23 Sep 2026 13:05:13 +0000
Message-ID: <566187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566187
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `forgejo-mcp` from 3.0.1 to 3.2.0 and adds me as a co-maintainer (with the existing maintainer @malikwirin kept).

Changelog: https://git.b4mad.industries/agentic-forges/forgejo-mcp/src/tag/v3.2.0/CHANGELOG.md

Notable changes since 3.0.1 — no breaking changes (the 3.0.0 breakage is already packaged):

* 3.1.0: issue tools accept label *names* on create/assign/replace; hardening of `create_*_attachment` against runaway uploads; the transport can bind a single loopback family and now refuses to start when a loopback port is taken on either family.
* 3.2.0: new OAuth resource-server auth mode (`-auth-mode resource-server`) that validates a provider-issued JWT and mints a Forgejo Authorized Integration token; new package tools (list/get/delete/list files); new `get_commit_statuses` tool; cross-repo issue dependencies via optional `depends_on_owner`/`depends_on_repo`.

The `passthrough` auth mode remains the default, so existing configurations are unaffected.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`. (`versionCheckHook` via `doInstallCheck`)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

`./result/bin/forgejo-mcp --version` reports `forgejo-mcp 3.2.0` and `--help` lists the new resource-server flags.

## Automation/AI disclosure

Per the [automation/AI policy]: the version bump and hashes were produced with `nix-update` (exempt standard community automation). Claude Code (Claude Opus 5, `claude-opus-5`) assisted with the changelog review, the maintainer-list edit, and drafting this pull request summary; this is disclosed in the commits via `Assisted-by:` trailers. I have reviewed the full diff, built the package, and verified the resulting binary myself, and I am accountable for this contribution.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566187
base-commit: fbe521e97dfc17479174e5875471c3fc110dce11
