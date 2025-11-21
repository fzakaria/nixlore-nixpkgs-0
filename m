From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.*: refactor to modern conventions
Date: Fri, 21 Nov 2025 14:58:18 +0000
Message-ID: <463772.r3493117466@nixpkgs.nixlore.dev>
In-Reply-To: <463772@nixpkgs.nixlore.dev>
References: <463772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463772#pullrequestreview-3493117466
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR refactors tcl-modules packages to follow modern Nix conventions by removing `with lib;` statements, updating to the `hash` attribute, using `tag` for version-based git references, and improving error detection in `substituteInPlace`.

- Removed `with lib;` from meta blocks and qualified all lib attributes
- Replaced deprecated `sha256` with `hash` attribute in all fetch calls
- Replaced `rev` with `tag` when using version tags in `fetchFromGitHub`
- Updated `substituteInPlace` to use `--replace-fail` for better error detection

### Reviewed changes

Copilot reviewed 9 out of 9 changed files in this pull request and generated 9 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/development/tcl-modules/critcl/default.nix | Refactored meta block and updated fetchFromGitHub to use tag |
| pkgs/development/tcl-modules/by-name/wa/wapp/package.nix | Removed `with lib;` from meta block and qualified attributes |
| pkgs/development/tcl-modules/by-name/ti/tix/package.nix | Replaced sha256 with hash for fetchurl and fetchpatch calls |
| pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix | Updated to use tag in fetchFromGitHub and refactored meta block |
| pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix | Replaced sha256 with hash and refactored meta block |
| pkgs/development/tcl-modules/by-name/mu/mustache-tcl/package.nix | Updated to use tag in fetchFromGitHub and refactored meta block |
| pkgs/development/tcl-modules/by-name/it/itktcl/package.nix | Replaced sha256 with hash and refactored meta block |
| pkgs/development/tcl-modules/by-name/in/incrtcl/package.nix | Updated substituteInPlace to use --replace-fail and refactored meta block |
| pkgs/development/tcl-modules/by-name/ex/expect/package.nix | Removed `with lib;` from meta block and qualified attributes |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
