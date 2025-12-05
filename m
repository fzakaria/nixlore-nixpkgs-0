From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 05 Dec 2025 01:52:01 +0000
Message-ID: <467970.r3542803574@nixpkgs.nixlore.dev>
In-Reply-To: <467970@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#pullrequestreview-3542803574
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `nix-prefetch-scripts` package and its individual component scripts from the centralized `pkgs/tools/package-management/nix-prefetch-scripts/` directory to the `pkgs/by-name/ni/` structure, following the nixpkgs by-name organization standard.

**Key changes:**
- Splits the monolithic package definition into separate by-name packages for each prefetch script
- Creates individual package files for nix-prefetch-bzr, nix-prefetch-cvs, nix-prefetch-darcs, nix-prefetch-git, nix-prefetch-hg, nix-prefetch-pijul, and nix-prefetch-svn
- Updates nix-prefetch-scripts to be a buildEnv that bundles the individual packages

### Reviewed changes

Copilot reviewed 10 out of 10 changed files in this pull request and generated 16 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes the inherit statement that previously imported all nix-prefetch packages from the centralized location |
| pkgs/tools/package-management/nix-prefetch-scripts/default.nix | Updates the legacy file to reference the new by-name packages instead of defining them locally |
| pkgs/by-name/ni/nix-prefetch-bzr/package.nix | New standalone package for nix-prefetch-bzr script |
| pkgs/by-name/ni/nix-prefetch-cvs/package.nix | New standalone package for nix-prefetch-cvs script |
| pkgs/by-name/ni/nix-prefetch-darcs/package.nix | New standalone package for nix-prefetch-darcs script |
| pkgs/by-name/ni/nix-prefetch-git/package.nix | New standalone package for nix-prefetch-git script |
| pkgs/by-name/ni/nix-prefetch-hg/package.nix | New standalone package for nix-prefetch-hg script |
| pkgs/by-name/ni/nix-prefetch-pijul/package.nix | New standalone package for nix-prefetch-pijul script |
| pkgs/by-name/ni/nix-prefetch-svn/package.nix | New standalone package for nix-prefetch-svn script |
| pkgs/by-name/ni/nix-prefetch-scripts/package.nix | New bundle package that combines all individual prefetch scripts using buildEnv |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
