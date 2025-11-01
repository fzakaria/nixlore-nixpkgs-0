From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox: migrate to by-name
Date: Sat, 01 Nov 2025 20:15:43 +0000
Message-ID: <457621.r3407705466@nixpkgs.nixlore.dev>
In-Reply-To: <457621@nixpkgs.nixlore.dev>
References: <457621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457621#pullrequestreview-3407705466
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR refactors the `dosbox` package by moving it from the centralized `all-packages.nix` to the new by-name structure at `pkgs/by-name/do/dosbox/package.nix`. However, the migration introduces a logic error that inverts the platform-specific SDL dependency selection.

- Moved `dosbox` definition from `all-packages.nix` to by-name structure
- Inlined SDL dependency selection logic into the package definition
- Added minor whitespace cleanup in the description

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed the centralized `dosbox` package definition with its SDL override |
| pkgs/by-name/do/dosbox/package.nix | Added SDL dependency imports and platform-conditional logic for SDL selection |

Comments suppressed due to low confidence (2)
**pkgs/by-name/do/dosbox/package.nix:43**
* The SDL dependency logic is inverted compared to the original. The original code in `all-packages.nix` was `SDL = if stdenv.hostPlatform.isDarwin then SDL else SDL_compat`, which uses `SDL` on Darwin and `SDL_compat` elsewhere. This new code does the opposite: it uses `SDL_compat` on Darwin and `SDL` elsewhere. This should be `(if stdenv.hostPlatform.isDarwin then SDL else SDL_compat)` to maintain the original behavior.
**pkgs/by-name/do/dosbox/package.nix:51**
* The SDL dependency logic is inverted compared to the original. The original code in `all-packages.nix` was `SDL = if stdenv.hostPlatform.isDarwin then SDL else SDL_compat`, which uses `SDL` on Darwin and `SDL_compat` elsewhere. This new code does the opposite: it uses `SDL_compat` on Darwin and `SDL` elsewhere. This should be `(if stdenv.hostPlatform.isDarwin then SDL else SDL_compat)` to maintain the original behavior.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
