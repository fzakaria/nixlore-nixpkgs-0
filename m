From: "jrolfs" <jrolfs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atuin: enable ai and hex build features
Date: Mon, 30 Mar 2026 20:13:25 +0000
Message-ID: <505093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505093
X-GitHub-Login: jrolfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Enable `ai` and `hex` build features for atuin, which were added to upstream defaults but are missing from the nixpkgs package
- Since `buildNoDefaultFeatures = true` is set (to exclude `check-update`), new default features need to be added to `buildFeatures` manually

### AI

LLM-powered English-to-shell command generation via Atuin Hub (opt-in, disabled by default in atuin config).

- [Docs: AI introduction](https://docs.atuin.sh/cli/ai/introduction/)
- [Docs: AI settings](https://docs.atuin.sh/cli/ai/settings/)

### Hex

Lightweight PTY proxy that renders the TUI search overlay on top of previous terminal output without entering fullscreen.

- [Docs: Hex reference](https://docs.atuin.sh/cli/reference/hex/)

Both features were introduced in [Atuin v18.13](https://blog.atuin.sh/atuin-v18-13/).

> **Note:** `ai` and `hex` are the only default upstream features currently missing from `buildFeatures` (beyond the intentionally excluded `check-update`). The full upstream default list is: `client`, `sync`, `clipboard`, `check-update`, `daemon`, `ai`, `hex`.

## Test plan

- [x] Built locally with nix-darwin and verified `atuin hex` and `atuin ai` subcommands are available

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505093
base-commit: 9c45cb79ec1f697ea29f210865460b5eb567e309
