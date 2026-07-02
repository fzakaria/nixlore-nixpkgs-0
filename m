From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.9.2 -> 2.10.0, update source
Date: Thu, 02 Jul 2026 03:54:09 +0000
Message-ID: <537648.r4614394260@nixpkgs.nixlore.dev>
In-Reply-To: <537648@nixpkgs.nixlore.dev>
References: <537648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537648#pullrequestreview-4614394260
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the `ncdu` package to a newer upstream release and switches the source to the maintained GitHub fork, motivated by concerns that the original upstream hosting may become unavailable.

**Changes:**
- Bump `ncdu` from `2.9.2` to `2.10.0` and switch `src`/metadata URLs to `github.com/BratishkaErik/ncdu`.
- Update the Zig-based build to use `zig_0_16` and introduce dependency fetching via `zig.fetchDeps`.
- Replace the bespoke updater script with `nix-update-script`, and update the `1.x` derivation to fetch from GitHub (adding `autoreconfHook`).

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/nc/ncdu/update.sh | Removes the old updater script (replaced by `nix-update-script` in `package.nix`). |
| pkgs/by-name/nc/ncdu/package.nix | Updates `ncdu` to 2.10.0, switches source to GitHub fork, updates Zig/tooling and metadata. |
| pkgs/by-name/nc/ncdu/1.nix | Switches the `1.22` derivation to fetch from the GitHub fork and adds `autoreconfHook` for building from a VCS source. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
