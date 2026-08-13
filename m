From: "AlephCasara" <AlephCasara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] deepseek-harness: init at 0.1.0-rc.5
Date: Thu, 13 Aug 2026 23:07:19 +0000
Message-ID: <552467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552467
X-GitHub-Login: AlephCasara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds DeepSeek Harness (`dsh`), the open-source agent harness developed by
DeepSeek AI, at developer-preview version 0.1.0-rc.5.

This builds the corresponding public upstream source revision and uses the
upstream `pnpm-lock.yaml` through `fetchPnpmDeps` and `pnpmConfigHook`.

I intentionally package rc.5 rather than the newer rc.6 npm artifact because
rc.6 does not currently have a corresponding public source revision/lockfile.
This keeps dependency resolution upstream-owned instead of maintaining a
downstream-generated npm lockfile in nixpkgs.

The package:
- builds the upstream PNPM workspace with Node.js 24;
- deploys the production CLI dependency closure only;
- runs with `nodejs-slim_24`;
- provides PNPM at runtime for `dsh plugin`;
- verifies CLI and headless operation;
- starts `dsh web` on loopback and verifies a real HTTP response;
- exercises `node-pty` with a real PTY;
- loads Koffi, Sharp, and node-addon-require-builtin;
- probes Landlock enforcement;
- checks for broken symlinks and build-directory references.

Supported platforms:
- x86_64-linux
- aarch64-linux

Local functional testing and nixpkgs-review were performed on x86_64-linux.

Packaging analysis and the Nix expression were assisted by OpenAI Codex
(GPT-5.6 Sol); I manually reviewed and tested the resulting changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552467
base-commit: ffecace008793fc02c23ea591c192d1cf8e581bb
