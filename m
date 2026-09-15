From: "rschaffar" <rschaffar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gogcli: 0.38.1 -> 0.40.0
Date: Tue, 15 Sep 2026 09:53:52 +0000
Message-ID: <563531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563531
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `gogcli` from 0.38.1 to 0.40.0.

Supersedes #560455, which proposed 0.39.1 before the 0.40.0 release became available.

Upstream 0.39.x added opt-in read-only AdSense commands, Workspace Chat message search, quota-project selection, Gmail `reply_to` support, Docs A3 page size, repeated-page-token protection across paginated services, and refreshed Google support and MCP dependencies. Version 0.40.0 adds bounded 24-hour Discovery-document caching with `--no-cache` bypass, Sheets tab duplication and exact-tab raw reads, Drive listing sort controls, Slides paragraph styling and multi-element deletion, and fixes for Sheets zero indices and Slides text-style preservation.

The package remains a single `gog` binary with the same linker metadata variables and no new runtime dependencies.

- Changelog: [0.40.0](https://github.com/openclaw/gogcli/blob/a3065f53c38f31ae1c7e0edfcb5923652ee08d03/CHANGELOG.md#0400---2026-09-11)
- Included changelogs: [0.39.1](https://github.com/openclaw/gogcli/blob/6895139ab1b46c2f0548d0244c345ef5f68663b1/CHANGELOG.md#0391---2026-09-05), [0.39.0](https://github.com/openclaw/gogcli/blob/b058dbbaeb4437f506656cb13493717906d3ec4e/CHANGELOG.md#0390---2026-09-03)
- [Full diff (v0.38.1 → v0.40.0)](https://github.com/openclaw/gogcli/compare/324f656a4949c3adbf8e1f18066d3965757ed9db...a3065f53c38f31ae1c7e0edfcb5923652ee08d03)

Verification:

- Built `gogcli` and `passthru.tests.version` with Go 1.27.1 on x86_64-linux and emulated aarch64-linux; both outputs contain only `gog` and report the exact version metadata.
- Ran the complete upstream `go test ./...` suite against vendored dependencies; all 45 package results passed, including the pagination, Discovery-cache, and new command tests. The output introduces no new runtime dependency.
- Verified the active `deepthought` closure and installed `gog-projektbuero` wrapper, including credential-free help, schema, and `--dry-run` checks for the affected interfaces and the `--gmail-no-send` guard. No account or live Google API access was used.
- `nixpkgs-review` identified and built only `gogcli` successfully.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (emulated)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

AI assistance: pi (openai-codex/gpt-5.6-sol) helped inspect upstream changes, prepare the package update, and draft this description; all reported changes and tests were verified locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563531
base-commit: f8097f92f52abc946d68d690443030c4dd1e31d9
