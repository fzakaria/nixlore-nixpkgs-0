From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Janet: Prototype setup hooks and bundles
Date: Fri, 10 Jul 2026 05:11:04 +0000
Message-ID: <540208.r4668660022@nixpkgs.nixlore.dev>
In-Reply-To: <540208@nixpkgs.nixlore.dev>
References: <540208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540208#pullrequestreview-4668660022
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR prototypes first-class Janet “bundle” packaging support in Nixpkgs by introducing a `janetPackages` scope, adding setup hooks for bundle installation / JPM shimming, and providing a `buildJanetBundle` helper to build bundle-based Janet libraries.

**Changes:**
- Refactors Janet packaging into a `janetPackages` scope and re-exports `janet`/`jpm` at top-level.
- Adds bundle-related setup hooks (bundle install + optional JPM shim) and a `JANET_PATH` setup hook.
- Introduces `buildJanetBundle` and adds the `spork` contrib bundle.

### Reviewed changes

Copilot reviewed 9 out of 9 changed files in this pull request and generated 6 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Introduces `janetPackages` scope and re-exports `janet`/`jpm`. |
| pkgs/development/interpreters/janet/default.nix | Refactors Janet-related expressions into a scoped attrset. |
| pkgs/development/interpreters/janet/janet.nix | Moves Janet interpreter derivation into its own file and adds setup hook wiring. |
| pkgs/development/interpreters/janet/setup-hook.sh | Adds `JANET_PATH` environment hook for consumers of Janet packages. |
| pkgs/development/interpreters/janet/hooks/default.nix | Defines `bundleInstallHook` and `bundleShimJpmHook` setup hooks. |
| pkgs/development/interpreters/janet/hooks/bundle-install-hook.sh | Implements bundle installation behavior via `janet --install`. |
| pkgs/development/interpreters/janet/hooks/bundle-shim-jpm-hook.sh | Adds JPM-to-bundle shim generation during patching. |
| pkgs/development/interpreters/janet/bundle.nix | Adds `buildJanetBundle` helper via `lib.extendMkDerivation`. |
| pkgs/development/interpreters/janet/spork.nix | Adds the official `spork` bundle package. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
