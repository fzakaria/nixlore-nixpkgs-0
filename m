From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adwaita-qt: migrate to by-name, refactor
Date: Sun, 30 Nov 2025 14:39:48 +0000
Message-ID: <466580.r3521399418@nixpkgs.nixlore.dev>
In-Reply-To: <466580@nixpkgs.nixlore.dev>
References: <466580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466580#pullrequestreview-3521399418
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR modernizes the `adwaita-qt` package by migrating it to the `by-name` structure and refactoring the Qt5/Qt6 support mechanism. The changes consolidate package definitions and use modern Nix conventions.

- Moved package from `pkgs/data/themes/adwaita-qt/` to `pkgs/by-name/ad/adwaita-qt/`
- Refactored to use `finalAttrs` pattern and explicit Qt version dependencies
- Created separate `adwaita-qt6` package that overrides the base package with `useQt6 = true`

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| `pkgs/by-name/ad/adwaita-qt/package.nix` | Main package definition migrated to by-name with modernized syntax, explicit Qt5/Qt6 dependency handling, and `finalAttrs` pattern |
| `pkgs/by-name/ad/adwaita-qt6/package.nix` | New Qt6 variant that cleanly overrides the base package |
| `pkgs/top-level/all-packages.nix` | Removed old package definitions that are now auto-discovered from by-name |

Comments suppressed due to low confidence (1)
**pkgs/by-name/ad/adwaita-qt/package.nix:46**
* The buildInputs logic is incorrect. When `useQt6 = true`, the package will include both `qt5.qtbase` (line 36) and `qt6.qtwayland` (line 45), but it's missing `qt6.qtbase` which is required for Qt6 builds. The `qt5.qtbase` should be conditionally added only when `useQt6 = false`.

Suggested fix:
```nix
buildInputs = lib.optionals (!useQt6) [
  qt5.qtbase
]
++ lib.optionals stdenv.hostPlatform.isLinux [
  xorg.libxcb
]
++ lib.optionals (!useQt6 && stdenv.hostPlatform.isLinux) [
  qt5.qtx11extras
]
++ lib.optionals useQt6 [
  qt6.qtbase
  qt6.qtwayland
];
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
