From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-desktop: init at 1.20186.1
Date: Sun, 22 Mar 2026 01:05:59 +0000
Message-ID: <502081.r3987223895@nixpkgs.nixlore.dev>
In-Reply-To: <502081@nixpkgs.nixlore.dev>
References: <502081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502081#pullrequestreview-3987223895
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new Nixpkgs package for Anthropic’s Claude Desktop macOS app (unfree, upstream universal zip), including a wrapper binary in `$out/bin`, install-time updater disabling, version-check install validation, and an updater script to track upstream releases.

**Changes:**
- Introduce `pkgs/by-name/cl/claude-desktop` packaging for the upstream macOS universal release archive.
- Add `versionCheckHook`-based plist validation and an external `update.sh` to bump `version`, `release`, and `src` hash.
- Register new maintainer `ianhollow` and assign as package maintainer.

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/cl/claude-desktop/package.nix | New derivation that installs `Claude.app`, exposes `claude-desktop`, disables in-app auto-updates, and adds install-time version checking. |
| pkgs/by-name/cl/claude-desktop/update.sh | New nix-shell updater that reads upstream `RELEASES.json`, extracts the release ID, computes the zip hash, and updates `package.nix`. |
| maintainers/maintainer-list.nix | Adds the `ianhollow` maintainer entry used by the new package metadata. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
