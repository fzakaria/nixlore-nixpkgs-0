From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] browserpass: 3.1.0 -> 3.1.2
Date: Wed, 07 Oct 2026 09:48:12 +0000
Message-ID: <571237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571237
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/browserpass/browserpass-native/compare/3.1.0...v3.1.2

Upstream switched to `v`-prefixed tags, which is why the automatic updates stopped at 3.1.0.

The `v3.1.2` tag also has a packaging problem: the module path gained a `/v3` suffix but the code still imports its own packages through the old path, with a pinned self-dependency, so the tag builds the old sources and `browserpass --version` reports 3.1.0 (this makes `passthru.tests.version` fail). Upstream fixed it the day after the release in browserpass/browserpass-native#166; that commit is applied with `fetchpatch` until there is a new tag.

Tested on x86_64-linux: `passthru.tests.version` passes, and I used it as the native messaging host for the Firefox extension with my own password store (listing entries and filling logins).

I used Claude Code (claude-opus-5-5) to track down the version mismatch, prepare the change and write this description; I reviewed the diff and did the browser testing myself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Package tests at `passthru.tests`.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571237
base-commit: e499c555cfea18eda4e06cf0aae9fb45ed25cb7e
