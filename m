From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 21:25:16 +0000
Message-ID: <499915.r3949298976@nixpkgs.nixlore.dev>
In-Reply-To: <499915@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#pullrequestreview-3949298976
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds macOS (Darwin) support for Steam by introducing a Darwin “bootstrap” payload under `steam-unwrapped`, while keeping `steam` as the user-facing wrapper consistent with nixpkgs wrapped/unwrapped patterns.

**Changes:**
- Split `steam` into per-platform implementations (`linux.nix` / `darwin.nix`) selected by `steam/package.nix`.
- Split `steam-unwrapped` into per-platform implementations, adding a Darwin bootstrap derivation plus a Darwin updater script.
- Make `steam-run` / `steam-run-free` Linux-only at the top level to avoid Darwin evaluation failures.

### Reviewed changes

Copilot reviewed 8 out of 8 changed files in this pull request and generated 2 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Gates `steam-run` attrs to Linux so Darwin doesn’t reference missing passthru attrs. |
| pkgs/by-name/st/steam/package.nix | Dispatches to Linux vs Darwin wrapper implementations. |
| pkgs/by-name/st/steam/linux.nix | Extracts existing Linux FHS-wrapper logic into its own file. |
| pkgs/by-name/st/steam/darwin.nix | Adds Darwin wrapper that re-exports the bootstrap app bundle and `steam` launcher. |
| pkgs/by-name/st/steam-unwrapped/package.nix | Dispatches to Linux vs Darwin “unwrapped” implementations. |
| pkgs/by-name/st/steam-unwrapped/linux.nix | Extracts existing Linux `steam-unwrapped` derivation into its own file. |
| pkgs/by-name/st/steam-unwrapped/darwin.nix | Adds Darwin bootstrap payload derivation (signed app bundle + wrapper). |
| pkgs/by-name/st/steam-unwrapped/update-darwin.py | Adds updater for Darwin bootstrap metadata based on Valve’s public manifest. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
