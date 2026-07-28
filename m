From: "yasunori0418" <yasunori0418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sara: init at 0.9.2
Date: Tue, 28 Jul 2026 16:04:59 +0000
Message-ID: <546742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546742
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [SARA](https://github.com/cledouarec/sara) (Solution Architecture Requirement for Alignment), a CLI that manages architecture documents and requirements as an interconnected knowledge graph. It uses plain Markdown files with YAML frontmatter as the single source of truth, providing traceability between requirements, design and implementation without a database or a proprietary format.

Homepage: https://embedded-leadership.com/projects/sara/
Changelog: https://github.com/cledouarec/sara/blob/sara-cli-v0.9.2/sara-cli/CHANGELOG.md

Packaging notes:

- Upstream is a Cargo workspace that tags `sara-cli` and `sara-core` separately. This packages the CLI, which provides the `sara` binary, so `src` follows the `sara-cli-v*` tags and `passthru.updateScript` is constrained with `--version-regex` to avoid picking up `sara-core-v*` tags.
- The CLI integration tests shell out to `git` to build fixture repositories, so `git` is added to `nativeCheckInputs`.
- One unit test (`repository::git::tests::test_is_git_repo`) asserts that the working directory is a git repository. Upstream notes this in a comment (`// This test assumes we're running from within the sara repo`), and it only holds when running from an upstream checkout rather than an unpacked tarball, so it is skipped via `checkFlags`. The remaining 283 tests pass.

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
- [x] Follows the [automation/AI policy].

`nixpkgs-review` was not run because this is a new package with no reverse dependencies.

Beyond `--version` and `--help`, basic functionality was exercised end to end in a scratch git repository: `sara init swreq` generated valid frontmatter with an auto-assigned ID, `sara check` parsed the documents and reported the resulting graph, and `sara schema` exported the active model.

Upstream CI builds and tests on Linux, macOS and Windows, and the dependency tree is pure Rust with no platform-specific native dependencies, so `meta.platforms` is set to `unix`. Only x86_64-linux was tested locally; feedback from ofborg on darwin is welcome.

Automation disclosure, per the [automation/AI policy]: Claude Code (Opus 5) was used to research upstream packaging details and draft the package definition, this pull request summary, and the commit messages. All output was reviewed and the build, test suite and binary were verified locally before submission. The commits carry `Assisted-by: Claude Code (Opus 5)` trailers.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/546742
base-commit: 55a47467088f122a37ca223c1663c7ec4a74be60
