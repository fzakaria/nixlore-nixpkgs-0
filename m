From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: switch to finalAttrs pattern #1
Date: Sun, 18 Jan 2026 19:59:32 +0000
Message-ID: <481410.r3675736589@nixpkgs.nixlore.dev>
In-Reply-To: <481410@nixpkgs.nixlore.dev>
References: <481410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481410#pullrequestreview-3675736589
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request refactors 80+ Nix package definitions to use the `finalAttrs` pattern in `stdenv.mkDerivation` instead of the `rec` keyword. The changes aim to improve consistency and future-proof the codebase for upcoming Nixpkgs conventions.

**Changes:**
- Convert `stdenv.mkDerivation rec { ... }` to `stdenv.mkDerivation (finalAttrs: { ... })`
- Update all internal attribute references to use `finalAttrs.` prefix (e.g., `${version}` → `${finalAttrs.version}`)
- Update closing syntax from `}` to `})` to match the function call pattern

### Reviewed changes

Copilot reviewed 108 out of 108 changed files in this pull request and generated 10 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| azuredatastudio/package.nix | Converted to finalAttrs with extensive internal references updated |
| azpainter/package.nix | Simple conversion with version reference update |
| azimuth/package.nix | Converted with version substitution in preConfigure |
| any-nix-shell/package.nix | Simple conversion with tag reference |
| ansilove/package.nix | Converted with **problematic** changelog URL using src.tag |
| analog/package.nix | Converted with hardcoded string replacement |
| amberol/package.nix | Converted with cargo dependencies using finalAttrs |
| alfaview/package.nix | **Critical issue**: circular reference with buildInputs |
| alsa-scarlett-gui/package.nix | **Critical issue**: invalid src.name reference |
| aml/package.nix | **Critical issue**: invalid src.meta reference |
| aircrack-ng/package.nix | **Critical issue**: invalid src.rev reference |
| aiger/package.nix | **Critical issue**: circular reference in meta |
| adbfs-rootless/package.nix | **Critical issue**: invalid src.meta reference |
| acpilight/package.nix | **Critical issue**: undefined attribute reference |
| acme/package.nix | **Critical issue**: invalid src.name reference |
| _2048-in-terminal/package.nix | **Critical issue**: invalid src.meta reference |
| abaddon/package.nix | Converted with desktop item fields hardcoded to strings |
| (60+ other files) | Similar mechanical conversions with varying patterns |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
