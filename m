From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: migrate to by-name, update to 1.6+ordissimo1
Date: Thu, 15 Jan 2026 17:05:34 +0000
Message-ID: <480420.r3666676697@nixpkgs.nixlore.dev>
In-Reply-To: <480420@nixpkgs.nixlore.dev>
References: <480420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480420#pullrequestreview-3666676697
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the `gscrabble` game package, migrating it to version 1.6 from a new upstream repository, moving it to the by-name directory structure, and updating dependencies to use GTK4 instead of GTK3.

**Changes:**
- Migrated package from `pkgs/games/gscrabble/default.nix` to `pkgs/by-name/gs/gscrabble/package.nix`
- Updated from unstable version to 1.6 with new upstream repository (ThierryHFR instead of RaaH)
- Replaced GTK3 with GTK4 and updated to modern Python build format with custom installPhase

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed old top-level callPackage reference for gscrabble (now handled by by-name) |
| pkgs/by-name/gs/gscrabble/package.nix | New package location with updated version, GTK4 dependencies, and custom installPhase |

Comments suppressed due to low confidence (2)
**pkgs/by-name/gs/gscrabble/package.nix:54**
* The installPhase has a syntax issue: the closing quotes and semicolon are on the same line after `runHook postInstall` instead of on a new line. While this is valid Nix syntax, it's inconsistent with the formatting convention used in `preInstall` and throughout nixpkgs. Consider moving the closing `''` and `;` to a new line for better formatting consistency.
**pkgs/by-name/gs/gscrabble/package.nix:64**
* The homepage URL still points to the old repository (RaaH/gscrabble) but the source has been updated to ThierryHFR/gscrabble. The homepage should be updated to match the new upstream repository for consistency.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
