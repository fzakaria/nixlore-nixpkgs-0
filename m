From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libpng,libpng12: migrate to by-name
Date: Fri, 16 Jan 2026 15:20:50 +0000
Message-ID: <480725.r3671406800@nixpkgs.nixlore.dev>
In-Reply-To: <480725@nixpkgs.nixlore.dev>
References: <480725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480725#pullrequestreview-3671406800
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request migrates the `libpng` and `libpng12` package definitions from `pkgs/development/libraries/libpng/` to `pkgs/by-name/li/`, following Nixpkgs' recommended package organization structure. The migration includes refactoring Darwin bootstrap stdenv handling and updating hash formats.

**Changes:**
- Moved `libpng` and `libpng12` package files to the `pkgs/by-name/li/` structure
- Refactored Darwin bootstrap stdenv selection logic into the `libpng` package itself
- Updated `libpng12` hash from base32 `sha256` format to SRI `hash` format

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed explicit `libpng` and `libpng12` entries (now auto-discovered from pkgs/by-name) |
| pkgs/by-name/li/libpng/package.nix | Migrated libpng definition with internal bootstrap stdenv handling for Darwin |
| pkgs/by-name/li/libpng12/package.nix | Migrated libpng12 definition and modernized hash format |

Comments suppressed due to low confidence (2)
**pkgs/by-name/li/libpng/package.nix:20**
* Add a comment explaining why bootstrap stdenv is used for Darwin, similar to other packages like libxml2. The comment should clarify that libpng is a dependency of xcbuild and using bootstrap stdenv avoids infinite recursion by not propagating xcrun.
**pkgs/by-name/li/libpng/package.nix:32**
* Use `stdenv'.hostPlatform.isFreeBSD` instead of `stdenv.hostPlatform.isFreeBSD` for consistency, since `stdenv'` is used throughout the rest of the derivation.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
