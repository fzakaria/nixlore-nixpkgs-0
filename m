From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Fri, 09 Jan 2026 16:40:47 +0000
Message-ID: <446807.r3644729067@nixpkgs.nixlore.dev>
In-Reply-To: <446807@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#pullrequestreview-3644729067
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates 11 packages from `pkgs/top-level/all-packages.nix` to the by-name directory structure, following Nixpkgs' organizational standards. The migration includes refactoring Python package definitions to use the newer `python3Packages.buildPythonApplication` pattern and updating dependency declarations to use `dependencies` instead of `propagatedBuildInputs`.

**Key changes:**
- Migrated 11 packages to the by-name structure, removing their callPackage declarations from all-packages.nix
- Standardized Python package definitions to use `python3Packages` parameter and `with python3Packages;` patterns
- Updated dependency declarations from `propagatedBuildInputs` to `dependencies` (and `nativeBuildInputs` to `build-system` where applicable)

### Reviewed changes

Copilot reviewed 15 out of 18 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed callPackage entries for 11 packages migrated to by-name |
| pkgs/by-name/sy/syncplay/package.nix | Migrated syncplay with updated Python package structure |
| pkgs/by-name/sy/syncplay/trusted_certificates.patch | Added patch file for syncplay |
| pkgs/by-name/sy/syncplay-nogui/package.nix | Created wrapper package for syncplay without GUI |
| pkgs/by-name/st/steamback/package.nix | Migrated steamback with updated dependency declarations |
| pkgs/by-name/sp/spf-engine/package.nix | Migrated spf-engine with updated Python package structure |
| pkgs/by-name/sc/scfbuild/package.nix | Migrated scfbuild with python3Packages pattern |
| pkgs/by-name/rs/rshell/package.nix | Migrated rshell with updated dependency structure |
| pkgs/by-name/nx/nxdomain/package.nix | Migrated nxdomain, added build-system declaration |
| pkgs/by-name/ni/nix-visualize/package.nix | Migrated nix-visualize with standardized structure |
| pkgs/by-name/mt/mtprotoproxy/package.nix | Migrated mtprotoproxy with python3Packages pattern |
| pkgs/by-name/mi/minijail-tools/package.nix | Migrated minijail-tools with cross-compilation support |
| pkgs/by-name/lu/lutris/package.nix | Created FHS environment wrapper for lutris |
| pkgs/by-name/lu/lutris-unwrapped/package.nix | Migrated lutris core package with updated structure |
| pkgs/by-name/lu/lutris-free/package.nix | Created wrapper package for lutris without Steam |
| pkgs/by-name/ki/kitti3/package.nix | Migrated kitti3 with updated build system declarations |
| pkgs/by-name/ki/kitti3/kitti3-fix-build-system.patch | Added patch for kitti3 build system |
| pkgs/by-name/fo/fortran-language-server/package.nix | Migrated fortran-language-server with pyproject format |

Comments suppressed due to low confidence (3)
**pkgs/by-name/fo/fortran-language-server/package.nix:10**
* When migrating from `format = "setuptools"` to `pyproject = true`, a `build-system` attribute must be added to specify setuptools as the build backend. Add: `build-system = with python3Packages; [ setuptools ];` after line 10.
**pkgs/by-name/st/steamback/package.nix:25**
* The package `pillow` is listed in both `buildInputs` (line 24) and `dependencies` (line 33). For Python packages, runtime dependencies should only be in `dependencies`. Remove `pillow` from `buildInputs` as it's already correctly included in `dependencies`.
**pkgs/by-name/ki/kitti3/package.nix:5**
* The parameters `i3ipc` and `poetry-core` are imported at the top level but are Python packages that should be accessed via `python3Packages`. Since the file now uses `with python3Packages;` in the build-system and dependencies sections, these top-level imports should be removed and accessed through the `with` statement instead.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
