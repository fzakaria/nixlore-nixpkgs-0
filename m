From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: migrate to by-name, switch to finalAttrs
Date: Mon, 19 Jan 2026 16:14:04 +0000
Message-ID: <481675.r3678803601@nixpkgs.nixlore.dev>
In-Reply-To: <481675@nixpkgs.nixlore.dev>
References: <481675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481675#pullrequestreview-3678803601
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request modernizes the `gnuplot` package by migrating it to the `by-name` directory structure and updating its implementation to use the `finalAttrs` pattern. The changes also introduce separate package files for the Qt and AquaTerm variants to make them more discoverable in the new structure.

**Changes:**
- Migrated `gnuplot` package from `pkgs/tools/graphics/gnuplot/default.nix` to `pkgs/by-name/gn/gnuplot/package.nix` with finalAttrs pattern
- Created separate variant packages (`gnuplot_qt` and `gnuplot_aquaterm`) as independent by-name entries
- Updated to consistently use `libsForQt5` for Qt dependencies instead of individual parameters

### Reviewed changes

Copilot reviewed 4 out of 5 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| `pkgs/by-name/gn/gnuplot/package.nix` | Main gnuplot package modernized with finalAttrs pattern and libsForQt5 integration |
| `pkgs/by-name/gn/gnuplot/set-gdfontpath-from-fontconfig.sh` | Helper script moved from old location to new by-name structure |
| `pkgs/by-name/gn/gnuplot_qt/package.nix` | New standalone package file for Qt-enabled gnuplot variant |
| `pkgs/by-name/gn/gnuplot_aquaterm/package.nix` | New standalone package file for AquaTerm-enabled gnuplot variant |
| `pkgs/top-level/all-packages.nix` | Removed old gnuplot package references (now auto-discovered from by-name) |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
