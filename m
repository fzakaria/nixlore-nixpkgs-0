From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel-headless: migrate to by-name
Date: Wed, 19 Nov 2025 14:55:27 +0000
Message-ID: <463205.r3483207830@nixpkgs.nixlore.dev>
In-Reply-To: <463205@nixpkgs.nixlore.dev>
References: <463205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463205#pullrequestreview-3483207830
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `crystfel` and `crystfel-headless` packages from the legacy location (`pkgs/applications/science/physics/crystfel`) to the new `pkgs/by-name` structure, improving package organization and maintainability.

Key changes:
- Moved `crystfel` package definition to `pkgs/by-name/cr/crystfel/package.nix` with all associated patch files
- Created a separate `pkgs/by-name/cr/crystfel-headless/package.nix` that derives from `crystfel` with `withGui = false`
- Removed inline package definitions from `pkgs/top-level/all-packages.nix`

### Reviewed Changes

Copilot reviewed 2 out of 5 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed inline `crystfel` and `crystfel-headless` package definitions |
| pkgs/by-name/cr/crystfel/package.nix | New location for the main `crystfel` package with complete build configuration |
| pkgs/by-name/cr/crystfel/link-to-argp-standalone-if-needed.patch | Patch file moved to new package location |
| pkgs/by-name/cr/crystfel/libccp4-use-hardcoded-syminfo-lib.patch | Patch file moved to new package location |
| pkgs/by-name/cr/crystfel-headless/package.nix | New package file that overrides `crystfel` with `withGui = false` |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
