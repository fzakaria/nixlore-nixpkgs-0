From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywal16: fix missing dependency; allow build with backends
Date: Mon, 15 Dec 2025 07:44:01 +0000
Message-ID: <470945.r3576858850@nixpkgs.nixlore.dev>
In-Reply-To: <470945@nixpkgs.nixlore.dev>
References: <470945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470945#pullrequestreview-3576858850
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR enhances pywal16 by fixing a missing dependency and adding support for optional color extraction backends. It introduces two new Python packages (fast-colorthief and haishoku) and allows users to build pywal16 with various backend options.

### Key Changes
- Fixes missing imagemagick runtime dependency in pywal16 by adding it to makeWrapperArgs
- Adds two new Python packages: fast-colorthief (v0.0.5) and haishoku (v1.1.8)
- Implements optional backend support for pywal16 with build-time flags (withColorthief, withColorz, withFastColorthief, withHaishoku, withModernColorthief)

### Reviewed changes

Copilot reviewed 4 out of 4 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Adds callPackage entries for fast-colorthief and haishoku in alphabetical order |
| pkgs/development/python-modules/haishoku/default.nix | Introduces haishoku package for dominant color extraction from images |
| pkgs/development/python-modules/fast-colorthief/default.nix | Introduces fast-colorthief package with custom build steps and CMake patches |
| pkgs/by-name/py/pywal16/package.nix | Adds imagemagick to PATH via makeWrapperArgs, implements optional backend dependencies, and fixes optional-dependencies list |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
