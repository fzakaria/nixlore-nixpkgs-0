From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: only install .app bundles on Darwin
Date: Sat, 14 Mar 2026 20:16:47 +0000
Message-ID: <499908.r3949243201@nixpkgs.nixlore.dev>
In-Reply-To: <499908@nixpkgs.nixlore.dev>
References: <499908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499908#pullrequestreview-3949243201
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adjusts the Darwin install behavior for `cargo-tauri` so only `.app` bundles are installed into `$out/Applications`, preventing updater artifacts (e.g., `*.app.tar.gz`) from leaking into Home Manager’s exposed `~/Applications`.

**Changes:**
- Update Darwin install hook to move only `*.app` bundles into `$out/Applications` and fail if none are produced.
- Extend the `cargo-tauri` Darwin test app to enable updater artifacts and verify `$out/Applications` contains only `.app` entries.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/ca/cargo-tauri/test-app.nix | Enables updater artifacts on Darwin and adds an install check that rejects non-`.app` entries in `$out/Applications`. |
| pkgs/by-name/ca/cargo-tauri/hook.nix | Changes Darwin install hook to install only `.app` bundles and error when none exist. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
