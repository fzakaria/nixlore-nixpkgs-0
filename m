From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Windsurf-Next as a package
Date: Thu, 23 Apr 2026 15:38:02 +0000
Message-ID: <512815.r4163828586@nixpkgs.nixlore.dev>
In-Reply-To: <512815@nixpkgs.nixlore.dev>
References: <512815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512815#pullrequestreview-4163828586
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new `windsurf-next` package variant (experimental “Next” channel) alongside existing `windsurf`, including an auto-update script and pinned per-platform source metadata. It also includes a Linux-specific workaround for upstream renaming `code.png` → `code-next.png`, which otherwise breaks `buildVscode`’s icon-copy step.

**Changes:**
- Introduce `pkgs/by-name/wi/windsurf-next` with `package.nix` and pinned `info.json` for supported platforms.
- Add an update script (`update.mts`) and minimal TS tooling config under `windsurf-next/update/` to refresh `info.json`.
- Override the Linux `installPhase` to adjust the icon filename expected by `buildVscode`’s generic installer logic.

### Reviewed changes

Copilot reviewed 6 out of 6 changed files in this pull request and generated 3 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/by-name/wi/windsurf-next/package.nix | Defines the new `windsurf-next` package using `buildVscode` and applies a Linux icon-name workaround via `overrideAttrs`. |
| pkgs/by-name/wi/windsurf-next/info.json | Pins per-platform version, VS Code base version, download URLs, and hashes for the “Next” channel. |
| pkgs/by-name/wi/windsurf-next/update/update.mts | Fetches latest metadata from the upstream update API and rewrites `info.json` when versions change. |
| pkgs/by-name/wi/windsurf-next/update/package.json | Dev-only tooling definition to run the update script locally. |
| pkgs/by-name/wi/windsurf-next/update/tsconfig.json | TypeScript configuration for validating the update script. |
| pkgs/by-name/wi/windsurf-next/update/.gitignore | Ignores local Node tooling artifacts for the update script directory. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
