From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Wed, 03 Dec 2025 22:45:04 +0000
Message-ID: <454559.r3537230401@nixpkgs.nixlore.dev>
In-Reply-To: <454559@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#pullrequestreview-3537230401
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR performs an automated migration of Python packages using `toPythonApplication` from `pkgs/top-level/all-packages.nix` to the `pkgs/by-name/` directory structure. The migration uses a Python script to systematically move package definitions to individual `package.nix` files.

**Key Changes:**
- Removes hundreds of `toPythonApplication` wrapper definitions from all-packages.nix
- Creates individual package.nix files in the pkgs/by-name directory structure
- Maintains backward compatibility by using the same underlying Python packages

### Reviewed changes

Copilot reviewed 293 out of 293 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes inline toPythonApplication wrapper definitions for migrated packages |
| pkgs/by-name/*/package.nix | Adds ~500+ new package.nix files following a consistent pattern to wrap Python packages as applications |
| pkgs/by-name/dv/dvc-with-remotes/package.nix | Special case: creates wrapper with custom options enabled |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
