From: "tbontb-iaq" <tbontb-iaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] motrix: 1.8.19 -> 2.1.1
Date: Fri, 30 Oct 2026 02:57:38 +0000
Message-ID: <580786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580786
X-GitHub-Login: tbontb-iaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motrix 2.x is an upstream rewrite of the original application (new profile
layout, new engine database schema, Electron 45, aria2 1.37.0-motrix.21). The
release assets are also renamed to per-architecture AppImages — the previous
`Motrix-<version>.AppImage` no longer exists — so the source is now selected by
host platform, which also makes `aarch64-linux` packaging possible.

The profile change is not transparent for existing 1.x users: 2.x does not take
over old downloads automatically, they have to be imported through the built-in
Migration Assistant, and the engine database is upgraded in place, so an older
engine cannot open it again. A release note documents this.

Upstream changelog: https://github.com/agalwood/Motrix/releases/tag/v2.1.1
Migration guide: https://github.com/agalwood/Motrix/blob/v2.1.1/docs/legacy-migration.md

Note that upstream ships third-party image assets in this release that are
explicitly *not* MIT-licensed (`THIRD_PARTY_NOTICES.md`, listed as
`NOASSERTION`); `meta.license` is left at `mit`, which is the license of the
project's own code.

The package currently has no maintainer in `meta.maintainers`; per
`pkgs/README.md` an update should add one, but that is left for a separate
follow-up PR on purpose.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy]. Disclosed below; the self-review and
      verification below were performed by the tool and still need manual
      confirmation by the submitting account.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux — only evaluated, not built locally; relies on CI for the
        arm64 AppImage (`nix eval --impure --expr '(import ./. { system = "aarch64-linux"; }).motrix.drvPath'`)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    `result/bin/motrix` starts under `xvfb-run` with an isolated
    `XDG_CONFIG_HOME`, writes its profile, starts the bundled aria2 engine and
    keeps running. (Executed by the tool listed below, pending manual
    confirmation.)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

### AI assistance disclosure

The diff, the commit message and this description were prepared with an
LLM-based tool (omp, model `deepseek-v4.1-flash`). The `nix-build`, the
`xvfb-run` smoke test and the `nix eval` platform checks were executed by the
same tool. This pull request stays a draft until the submitting account has
reviewed the diff and confirmed that verification.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/580786
base-commit: 24e2de9f098d49f62ab0dbedefd4ff4f05d4b49a
