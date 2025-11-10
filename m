From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: migrate to by-name
Date: Mon, 10 Nov 2025 16:17:34 +0000
Message-ID: <460387.r3444078497@nixpkgs.nixlore.dev>
In-Reply-To: <460387@nixpkgs.nixlore.dev>
References: <460387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460387#pullrequestreview-3444078497
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the buildah package from the centralized `pkgs/top-level/all-packages.nix` to the new `pkgs/by-name` directory structure, following nixpkgs' organization conventions.

**Key Changes:**
- Removes buildah and buildah-unwrapped entries from all-packages.nix
- Creates `pkgs/by-name/bu/buildah/package.nix` containing the wrapper that adds runtime dependencies
- Creates `pkgs/by-name/bu/buildah-unwrapped/package.nix` containing the core buildah package build

### Reviewed Changes

Copilot reviewed 1 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes buildah and buildah-unwrapped callPackage entries (cleanup of old location) |
| pkgs/by-name/bu/buildah/package.nix | New wrapper package that provides runtime dependencies (runc, crun, conmon, etc.) to buildah |
| pkgs/by-name/bu/buildah-unwrapped/package.nix | New core buildah package with build configuration and dependencies |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
