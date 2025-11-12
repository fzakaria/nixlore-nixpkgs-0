From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbe: migrate to pkgs/by-name and modernize derivation
Date: Wed, 12 Nov 2025 01:06:33 +0000
Message-ID: <460821.r3450778519@nixpkgs.nixlore.dev>
In-Reply-To: <460821@nixpkgs.nixlore.dev>
References: <460821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460821#pullrequestreview-3450778519
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `tbe` (The Butterfly Effect) package to the new `pkgs/by-name` structure and modernizes its derivation following current Nixpkgs conventions.

**Key changes:**
- Relocated package from `pkgs/games/the-butterfly-effect/default.nix` to `pkgs/by-name/tb/tbe/package.nix`
- Adopted the `finalAttrs` pattern for better self-reference handling
- Updated to modern hash format (`hash` instead of `sha256`)

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed explicit `tbe` entry as it's now auto-called from pkgs/by-name |
| pkgs/by-name/tb/tbe/package.nix | Migrated and modernized package derivation with finalAttrs pattern, consolidated Qt dependencies under libsForQt5, and updated meta attributes |

Comments suppressed due to low confidence (2)
**pkgs/by-name/tb/tbe/package.nix:54**
* The `maintainers` field should be a list. Change `lib.maintainers.raskin` to `[ lib.maintainers.raskin ]` to maintain the expected list format.
**pkgs/by-name/tb/tbe/package.nix:40**
* Inconsistent qualification of Qt dependencies. The `buildInputs` uses `with libsForQt5;` while `nativeBuildInputs` explicitly qualifies each package with `libsForQt5.`. For consistency, either use `with libsForQt5;` for both sections or explicitly qualify all packages.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
