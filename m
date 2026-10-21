From: "jamerrq" <jamerrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bumblebee-status: fix build with setuptools 82+
Date: Wed, 21 Oct 2026 17:33:46 +0000
Message-ID: <576929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576929
X-GitHub-Login: jamerrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`bumblebee-status` fails to build because `zpool.py` imports `pkg_resources`, which was removed in setuptools 82 (nixpkgs currently ships 83.0.0).

- Patch `zpool.py` to use `packaging.version.Version` instead of `pkg_resources.parse_version` (upstream `parse_version` was already an alias for it).
- Update the zpool test's `importorskip` so the test still runs.
- Add `packaging` to `nativeCheckInputs` and to the `zpool` plugin's `propagatedBuildInputs`.
- Pin the version in `setup.py` via `postPatch`: versioneer derives it from git, so the source tarball built as `0+unknown` and failed `pythonMetadataCheckPhase`.

Verified with `nix-build -A bumblebee-status` (312 passed, 24 skipped, 4 deselected) and with `plugins = p: [ p.zpool ]`.

Resolves #562948.

## AI assistance

- The patch and commit message were drafted with Claude Opus 5 (1M context), driven through OpenCode.
- Rebasing onto current master, the local build verification, and this PR description were done with OpenCode using DeepSeek V4.1 Flash Free.
- The result was verified locally with `nix-build -A bumblebee-status` and the `zpool` plugin override build.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [x] `nix-build -A bumblebee-status`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576929
base-commit: 509d050f25fa6c1e040c23272ccb4ac4a6441a95
