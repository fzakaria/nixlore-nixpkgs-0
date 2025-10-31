From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: migrate to by-name
Date: Fri, 31 Oct 2025 14:43:18 +0000
Message-ID: <457262.r3404624959@nixpkgs.nixlore.dev>
In-Reply-To: <457262@nixpkgs.nixlore.dev>
References: <457262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457262#pullrequestreview-3404624959
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `mame` package from the legacy location (`pkgs/applications/emulators/mame`) defined in `all-packages.nix` to the modern `pkgs/by-name` directory structure. The migration changes how Qt5 dependencies are accessed.

- Moved package definition from `all-packages.nix` to `pkgs/by-name/ma/mame/package.nix`
- Updated Qt5 dependency handling to import `libsForQt5` as a parameter
- Added a patch file for absolute paths configuration

### Reviewed Changes

Copilot reviewed 2 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed explicit `mame` definition; package now auto-imported from `by-name` |
| pkgs/by-name/ma/mame/package.nix | Updated to use `libsForQt5` parameter instead of direct `qtbase` and `wrapQtAppsHook` imports |
| pkgs/by-name/ma/mame/001-use-absolute-paths.diff | Added patch file to configure absolute paths for mame resources |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
