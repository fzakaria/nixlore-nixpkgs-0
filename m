From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Thu, 30 Jul 2026 12:26:04 +0000
Message-ID: <432872.r4818694909@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#pullrequestreview-4818694909
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds the `gamdl` Apple Music downloader to nixpkgs, including packaging of its required Python dependencies (`dataclass-click`, `pymp4`, `pywidevine`) and wiring `pywidevine` into Music Assistant’s `apple_music` provider dependency set.

**Changes:**
- Added `pkgs/by-name/ga/gamdl` as a Python application build with a Rust (maturin) component.
- Introduced new Python modules `dataclass-click`, `pymp4`, and `pywidevine`, and registered them in `python3Packages`.
- Updated Music Assistant provider dependencies to include `pywidevine` for `apple_music`.

### Reviewed changes

Copilot reviewed 7 out of 7 changed files in this pull request and generated 3 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Registers the new Python packages (`dataclass-click`, `pymp4`, `pywidevine`) in the Python package set. |
| pkgs/development/python-modules/pywidevine/default.nix | Adds the `pywidevine` Python module derivation (with a patch for construct 2.10 compatibility). |
| pkgs/development/python-modules/pywidevine/construct-2.10-compatibility.patch | Patch to fix `construct.Const` usage for construct 2.10. |
| pkgs/development/python-modules/pymp4/default.nix | Adds the `pymp4` Python module derivation. |
| pkgs/development/python-modules/dataclass-click/default.nix | Adds the `dataclass-click` Python module derivation. |
| pkgs/by-name/mu/music-assistant/providers.nix | Adds `pywidevine` to the `apple_music` provider dependency list. |
| pkgs/by-name/ga/gamdl/package.nix | Adds the `gamdl` Python application derivation (including vendored Cargo deps). |

Comments suppressed due to low confidence (1)
**pkgs/development/python-modules/pymp4/default.nix:30**
* `doCheck = false;` disables tests, so `nativeCheckInputs = [ pytestCheckHook ];` is currently unused and only increases the build inputs/closure. Either enable checks or drop the check hook inputs when checks are disabled.
```
  nativeCheckInputs = [ pytestCheckHook ];

  doCheck = false;
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
