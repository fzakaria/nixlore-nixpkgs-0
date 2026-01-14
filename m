From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b2sum: migrate to by-name and fix openmp usage
Date: Wed, 14 Jan 2026 22:20:11 +0000
Message-ID: <480181.r3663083510@nixpkgs.nixlore.dev>
In-Reply-To: <480181@nixpkgs.nixlore.dev>
References: <480181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480181#pullrequestreview-3663083510
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR restructures the `b2sum` package by migrating it to the by-name directory structure and updating it to consistently use `llvmPackages.openmp` instead of a generic `openmp` parameter.

**Changes:**
- Migrated package from `pkgs/tools/security/b2sum/default.nix` to `pkgs/by-name/b2/b2sum/package.nix`
- Replaced generic `openmp` parameter with `llvmPackages.openmp` throughout the package definition
- Updated `fetchFromGitHub` to use `tag`/`hash` instead of `rev`/`sha256`

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed explicit b2sum entry as it's now auto-discovered through by-name structure |
| pkgs/by-name/b2/b2sum/package.nix | Updated package definition with new parameter structure and modern conventions |

Comments suppressed due to low confidence (3)
**pkgs/by-name/b2/b2sum/package.nix:5**
* The parameter `llvmPackages ? null` should not be nullable in by-name packages. Looking at other similar packages in `pkgs/by-name`, they receive `llvmPackages` as a non-optional parameter and conditionally use `llvmPackages.openmp` in buildInputs based on platform conditions (e.g., `lib.optional stdenv.cc.isClang llvmPackages.openmp`). The nullable default creates issues: when `llvmPackages` is `null`, line 28 attempts to access `llvmPackages.openmp`, which would cause an evaluation error. Remove the `? null` default and conditionally include the openmp dependency in `buildInputs` instead.
**pkgs/by-name/b2/b2sum/package.nix:28**
* This line will fail if `llvmPackages` is `null` (as allowed by line 5). The buildInputs should conditionally include llvmPackages.openmp, for example: `buildInputs = lib.optional (llvmPackages != null) llvmPackages.openmp;` or better yet, make llvmPackages non-optional and use platform conditions like other by-name packages do (e.g., `lib.optional stdenv.cc.isClang llvmPackages.openmp`).
**pkgs/by-name/b2/b2sum/package.nix:30**
* The use of `lib.optional` here is incorrect. `lib.optional` returns a list containing the element when the condition is true, or an empty list when false. Wrapping it in square brackets creates a nested list structure `[[...]]` or `[[]]`. This should be `buildFlags = lib.optional (llvmPackages.openmp == null) "NO_OPENMP=1";` without the outer square brackets. Additionally, if llvmPackages is null (as allowed by line 5), accessing `llvmPackages.openmp` will fail.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
