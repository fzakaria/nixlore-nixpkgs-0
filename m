From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate python 3 packages to by-name
Date: Sat, 10 Jan 2026 21:04:39 +0000
Message-ID: <478818.r3647202198@nixpkgs.nixlore.dev>
In-Reply-To: <478818@nixpkgs.nixlore.dev>
References: <478818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478818#pullrequestreview-3647202198
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates four Python packages (`namespaced-openvpn`, `pdd`, `persistent-evdev`, and `tautulli`) to the `pkgs/by-name` directory structure while modernizing their package definitions to use the `python3Packages` attribute set.

**Changes:**
- Migrated four Python packages to `pkgs/by-name` directory with updated package definitions
- Updated all packages to use `python3Packages.buildPythonApplication` or `python3Packages.buildPythonPackage`
- Modernized hash attributes from `sha256` to `hash` format and applied `finalAttrs` pattern where appropriate

### Reviewed changes

Copilot reviewed 5 out of 5 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed explicit package references that are now auto-discovered from pkgs/by-name |
| pkgs/by-name/ta/tautulli/package.nix | Migrated to python3Packages with finalAttrs pattern and updated dependencies |
| pkgs/by-name/pe/persistent-evdev/package.nix | Migrated to python3Packages, changed propagatedBuildInputs to dependencies |
| pkgs/by-name/pd/pdd/package.nix | Migrated to python3Packages with finalAttrs pattern |
| pkgs/by-name/na/namespaced-openvpn/package.nix | Migrated to python3Packages but contains a critical syntax error |

Comments suppressed due to low confidence (1)
**pkgs/by-name/na/namespaced-openvpn/package.nix:21**
* The hash string is incorrectly split across two lines. The closing quote should be on the same line as the hash value to maintain proper string formatting.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
