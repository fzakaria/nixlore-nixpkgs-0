From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minijail,minijail-tools: refactor and migrate to by-name
Date: Sun, 23 Nov 2025 14:55:21 +0000
Message-ID: <464292.r3497820689@nixpkgs.nixlore.dev>
In-Reply-To: <464292@nixpkgs.nixlore.dev>
References: <464292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464292#pullrequestreview-3497820689
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `minijail` and `minijail-tools` packages from the category-based hierarchy to the modern `pkgs/by-name` structure while implementing several modernization improvements.

- Adopts the `finalAttrs` pattern for `minijail` to enable proper self-referencing
- Migrates to newer `fetchFromGitiles` tag attribute and `pyproject = true` for Python packages
- Improves robustness with `--replace-fail` for substitutions and removes outdated patterns like `with lib`

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes old package declarations, now handled by by-name structure |
| pkgs/by-name/mi/minijail/package.nix | Refactored with finalAttrs pattern, updated to use tag attribute, and cleaned up meta attributes |
| pkgs/by-name/mi/minijail-tools/package.nix | Migrated to pyproject=true, added explicit build-system, improved substitutions, and cleaned up meta attributes |

Comments suppressed due to low confidence (1)
**pkgs/by-name/mi/minijail-tools/package.nix:23**
* The `build-system` declaration uses `with python3Packages;` which is inconsistent with the meta attribute cleanup in this PR that removed `with lib`. For consistency with modern Nix best practices and the rest of this PR, this should be written explicitly as `build-system = [ python3Packages.setuptools ];`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
