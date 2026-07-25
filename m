From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: move to services.displayManager
Date: Sat, 25 Jul 2026 05:22:16 +0000
Message-ID: <545504.r4778551289@nixpkgs.nixlore.dev>
In-Reply-To: <545504@nixpkgs.nixlore.dev>
References: <545504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545504#pullrequestreview-4778551289
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Moves the ReGreet NixOS module option namespace from `programs.regreet` to `services.displayManager.regreet`, aligning it with other display-manager-related configuration and keeping compatibility via a renamed-option shim.

**Changes:**
- Renamed the module option tree to `services.displayManager.regreet` and added a `mkRenamedOptionModule` for backward compatibility.
- Updated `nixos/modules/module-list.nix` to reference the module at `./services/display-managers/regreet.nix`.
- Added a NixOS 26.11 release note entry documenting the option rename.

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| nixos/modules/services/display-managers/regreet.nix | Renames the module’s option namespace and adds a renamed-option compatibility import. |
| nixos/modules/module-list.nix | Switches the module list entry to the new module path. |
| nixos/doc/manual/release-notes/rl-2611.section.md | Documents the option rename in the 26.11 release notes. |

Comments suppressed due to low confidence (1)
**nixos/modules/services/display-managers/regreet.nix:156**
* The module sets `settings.GTK.*` as regular (non-`mkDefault`) values. If a user tries to override any of these keys via `services.displayManager.regreet.settings.GTK.*`, Nix will typically report conflicting definitions. Using `lib.mkDefault` for these derived defaults keeps the module’s theme/font options working while allowing users to override individual TOML keys without `mkForce`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
