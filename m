From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: hardcode desktopName values and remove from let bindings
Date: Sat, 25 Oct 2025 21:15:58 +0000
Message-ID: <455567.r3380244273@nixpkgs.nixlore.dev>
In-Reply-To: <455567@nixpkgs.nixlore.dev>
References: <455567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455567#pullrequestreview-3380244273
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR refactors desktop item definitions across multiple packages by hardcoding `desktopName` values instead of using `rec` patterns with `name` bindings. The changes also eliminate unnecessary `let` bindings where they only define single-use variables, simplifying the code structure.

Key changes:
- Removes `rec` from `makeDesktopItem` calls and hardcodes `desktopName` values directly
- Eliminates redundant `let` bindings that only define variables used once
- Inlines values like descriptions, metadata, and application names directly where they're used

### Reviewed Changes

Copilot reviewed 12 out of 12 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/tools/package-management/appimage-run/default.nix | Removed `let` binding for `fhsArgs` and `name`, moved `desktopItem` into main expression, hardcoded `desktopName` |
| pkgs/by-name/tl/tlaplus-toolbox/package.nix | Moved `desktopItem` from `let` binding into main derivation, hardcoded `desktopName` |
| pkgs/by-name/sr/srb2kart/package.nix | Removed `rec` pattern and hardcoded `desktopName` and `genericName` |
| pkgs/by-name/sr/srb2/package.nix | Removed `rec` pattern, inlined description, hardcoded `desktopName` and `genericName` |
| pkgs/by-name/jp/jprofiler/package.nix | Removed single-use variables (`jdk`, `nameApp`), renamed `meta` to `baseMeta`, hardcoded values in `desktopItem` |
| pkgs/by-name/ip/ipmiview/package.nix | Removed `rec` pattern and hardcoded `desktopName` |
| pkgs/by-name/hd/hdfview/package.nix | Removed `rec` pattern and hardcoded `desktopName`, `exec`, and `icon` |
| pkgs/by-name/fu/furmark/package.nix | Removed `description` variable, removed `rec` pattern, hardcoded values in `desktopItem` and `meta` |
| pkgs/by-name/fr/freefilesync/package.nix | Removed `rec` patterns from both desktop items and hardcoded all values |
| pkgs/by-name/bo/boxflat/package.nix | Removed `rec` pattern, hardcoded `desktopName` and `startupWMClass` |
| pkgs/applications/video/anilibria-winmaclinux/default.nix | Removed `rec` pattern, inlined `comment` value, hardcoded `desktopName` and `exec` |
| pkgs/applications/misc/opentrack/default.nix | Removed `rec` pattern and hardcoded `desktopName` |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
