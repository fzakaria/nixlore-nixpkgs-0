From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: migrate to by-name, switch to tag
Date: Thu, 15 Jan 2026 19:52:59 +0000
Message-ID: <480461.r3667311308@nixpkgs.nixlore.dev>
In-Reply-To: <480461@nixpkgs.nixlore.dev>
References: <480461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480461#pullrequestreview-3667311308
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `telegram-desktop` package to the standardized `pkgs/by-name` directory structure, consolidates all Qt and KDE dependencies to use `kdePackages`, and improves platform-specific handling for Darwin builds. The migration includes moving four files to the new location: the main package wrapper, the unwrapped package definition, the `tg_owt` dependency, and a patch for Abseil compatibility.

**Changes:**
- Moved telegram-desktop package from `pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/` to `pkgs/by-name/te/telegram-desktop/`
- Unified all Qt/KDE dependencies to use `kdePackages` consistently across both wrapped and unwrapped packages
- Introduced `stdenv'` variable to handle Darwin-specific LLVM 19 stdenv requirement more cleanly

### Reviewed changes

Copilot reviewed 3 out of 5 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed manual telegram-desktop entry as it's now auto-imported from by-name |
| pkgs/by-name/te/telegram-desktop/package.nix | Moved wrapper package with kdePackages consolidation and stdenv' refactoring |
| pkgs/by-name/te/telegram-desktop/unwrapped.nix | Moved unwrapped package with kdePackages consolidation and tag usage |
| pkgs/by-name/te/telegram-desktop/tg_owt.nix | Moved tg_owt dependency package (new file in diff) |
| pkgs/by-name/te/telegram-desktop/abseil-202508.patch | Moved patch for Abseil 202508 compatibility (new file in diff) |

Comments suppressed due to low confidence (1)
**pkgs/by-name/te/telegram-desktop/package.nix:6**
* The unwrapped package receives `stdenv` but the wrapper now uses `stdenv'` (llvmPackages_19.stdenv on Darwin). This means `unwrapped.nix` receives the original stdenv, not the Darwin-specific one. Consider passing `stdenv'` to unwrapped.nix instead to ensure consistency, or verify this is intentional.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
