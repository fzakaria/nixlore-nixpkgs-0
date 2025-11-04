From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cdemu: migrate to by-name and refactor definitions
Date: Tue, 04 Nov 2025 17:50:50 +0000
Message-ID: <458540.r3417948951@nixpkgs.nixlore.dev>
In-Reply-To: <458540@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540#pullrequestreview-3417948951
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR restructures CDEmu-related packages from the traditional `pkgs/applications/emulators/cdemu/` directory structure to the new `pkgs/by-name/` directory structure. The main changes involve:

- Moving and refactoring cdemu packages (libmirage, cdemu-daemon, cdemu-client, gcdemu, image-analyzer) to individual package directories under `pkgs/by-name/`
- Removing the old package files and the common-drv-attrs.nix shared helper
- Updating all-packages.nix to remove the now-redundant package definitions
- Updating vhba.nix to use finalAttrs pattern consistently

### Reviewed Changes

Copilot reviewed 12 out of 12 changed files in this pull request and generated 2 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes cdemu package references that are now auto-discovered via pkgs/by-name |
| pkgs/by-name/li/libmirage/package.nix | Moves libmirage to by-name structure with inline metadata |
| pkgs/by-name/im/image-analyzer/package.nix | Moves image-analyzer to by-name structure with inline metadata |
| pkgs/by-name/gc/gcdemu/package.nix | Moves gcdemu to by-name structure with inline metadata |
| pkgs/by-name/cd/cdemu-daemon/package.nix | Moves cdemu-daemon to by-name structure with inline metadata |
| pkgs/by-name/cd/cdemu-client/package.nix | Refactors cdemu-client with inline metadata, removing common-drv-attrs dependency |
| pkgs/applications/emulators/cdemu/vhba.nix | Updates to use finalAttrs pattern consistently |
| pkgs/applications/emulators/cdemu/*.nix | Deleted old package files (libmirage.nix, gui.nix, daemon.nix, client.nix, analyzer.nix) |

Comments suppressed due to low confidence (1)
**pkgs/by-name/cd/cdemu-client/package.nix:28**
* The attribute name `dependencies` should be `propagatedBuildInputs` for Python applications built with `buildPythonApplication`. The `dependencies` attribute is used in the new PEP 517 Python packaging, but this package uses `pyproject = false`, indicating it's not using PEP 517 packaging.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
