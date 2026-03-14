From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 20:44:34 +0000
Message-ID: <499915.r3949263986@nixpkgs.nixlore.dev>
In-Reply-To: <499915@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#pullrequestreview-3949263986
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds macOS (Darwin) support for Steam by splitting `steam`/`steam-unwrapped` into platform-specific implementations, keeping `steam` as the user-facing wrapper and moving the Darwin bootstrap payload into `steam-unwrapped`.

**Changes:**
- Refactors `pkgs/by-name/st/steam` into `linux.nix` + `darwin.nix`, with `package.nix` selecting by platform.
- Refactors `pkgs/by-name/st/steam-unwrapped` similarly, adding a Darwin bootstrap derivation that installs Valve’s signed `Steam.app` plus a `steam` wrapper.
- Adds `update-darwin.py` to update the Darwin bootstrap package from Valve’s public manifest + content-addressed archive.

### Reviewed changes

Copilot reviewed 7 out of 7 changed files in this pull request and generated 2 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/by-name/st/steam/package.nix | Dispatches to Linux vs Darwin implementation via `callPackage`. |
| pkgs/by-name/st/steam/linux.nix | Contains the prior Linux FHS wrapper logic (moved from `package.nix`). |
| pkgs/by-name/st/steam/darwin.nix | Adds a thin Darwin wrapper derivation that symlinks `steam-unwrapped` outputs and throws for `steam-run*`. |
| pkgs/by-name/st/steam-unwrapped/package.nix | Dispatches to Linux vs Darwin implementation via `callPackage`. |
| pkgs/by-name/st/steam-unwrapped/linux.nix | Contains the prior Linux `steam-unwrapped` derivation (moved from `package.nix`). |
| pkgs/by-name/st/steam-unwrapped/darwin.nix | New Darwin bootstrap payload derivation installing `Steam.app` + `bin/steam` wrapper, with install checks. |
| pkgs/by-name/st/steam-unwrapped/update-darwin.py | New updater script to refresh `steam-unwrapped` Darwin metadata from Valve upstream. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
