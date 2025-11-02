From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocoapods: move to pkgs/by-name and add cocoapods-beta variant
Date: Sun, 02 Nov 2025 14:48:32 +0000
Message-ID: <457817.r3408823519@nixpkgs.nixlore.dev>
In-Reply-To: <457817@nixpkgs.nixlore.dev>
References: <457817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457817#pullrequestreview-3408823519
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `cocoapods` package from the old directory structure (`pkgs/development/tools/cocoapods`) to the new `by-name` convention (`pkgs/by-name/co/cocoapods`). The migration also introduces a separate `cocoapods-beta` package.

Key changes:
- Removes cocoapods and cocoapods-beta entries from all-packages.nix (migrated to by-name)
- Adds new package structure with support for both stable and beta versions via a `beta` parameter
- Includes bundler gemfiles, lockfiles, and generated gemsets for both versions
- Adds an update script to regenerate dependency files
- Creates a separate cocoapods-beta package that overrides cocoapods with beta=true

### Reviewed Changes

Copilot reviewed 2 out of 10 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes manual cocoapods and cocoapods-beta definitions now handled by by-name convention |
| pkgs/by-name/co/cocoapods/package.nix | New package definition supporting both stable and beta versions via parameter |
| pkgs/by-name/co/cocoapods/update | Update script to regenerate gem dependencies for both versions |
| pkgs/by-name/co/cocoapods/Gemfile | Ruby dependency file for stable version |
| pkgs/by-name/co/cocoapods/Gemfile-beta | Ruby dependency file for beta version with prerelease support |
| pkgs/by-name/co/cocoapods/Gemfile.lock | Locked dependencies for stable version |
| pkgs/by-name/co/cocoapods/Gemfile-beta.lock | Locked dependencies for beta version |
| pkgs/by-name/co/cocoapods/gemset.nix | Nix expression of gem dependencies for stable version |
| pkgs/by-name/co/cocoapods/gemset-beta.nix | Nix expression of gem dependencies for beta version |
| pkgs/by-name/co/cocoapods-beta/package.nix | Beta variant package that overrides cocoapods with beta=true |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
