From: "JEFF7712" <JEFF7712@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aggregateModules: only regenerate output-owned module trees
Date: Mon, 16 Nov 2026 19:34:43 +0000
Message-ID: <589138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589138
X-GitHub-Login: JEFF7712
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When aggregating a single module source, buildEnv leaves the kernel version directory symlinked to that input. The existing writability check can succeed when inputs are writable, for example in unsandboxed builds running as root. This allows depmod to modify the input's dependency maps, and certificate merging can then fail because the source and destination are the same file.

Check that the resolved module directory is inside $out before regenerating dependency maps and merging certificates. Trees linked to an input retain their existing metadata; merged trees owned by the output are processed as before.

Add tests covering writable inputs reached through an ancestor symlink, dependency map regeneration and certificate merging for output-owned trees, empty inputs, and inconsistent kernel versions.

Tested on x86_64-linux using the available pinned package set:
- The regression test passes with this change and fails with the original writability check.
- Additional buildEnv integration checks pass for single-source and merged module trees.
- nixfmt and git diff --check pass.

The tests use fixture modules and a stubbed depmod. No real kernel build or boot test was performed.

Assisted-by: OpenAI Codex (GPT-6)

## Things done

- [x] Fits [CONTRIBUTING.md] and other applicable READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
- Tested, as applicable:
  - [x] Tests in pkgs/test for functions and core functionality.
  - [ ] Ran nixpkgs-review on this PR.
  - [ ] NixOS tests.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589138
base-commit: ca88008db89ac69eb4ede0abe1ed257e4932b5c4
