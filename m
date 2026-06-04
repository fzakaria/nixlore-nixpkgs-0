From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spsdk: drop
Date: Thu, 04 Jun 2026 14:41:39 +0000
Message-ID: <527947.r4428775268@nixpkgs.nixlore.dev>
In-Reply-To: <527947@nixpkgs.nixlore.dev>
References: <527947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527947#pullrequestreview-4428775268
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Removes the broken/unmaintained `python3Packages.spsdk` derivation from nixpkgs and adds an explicit alias that throws to make the removal user-visible, while adjusting related SPSDK plugin packages to no longer reference `spsdk`.

**Changes:**
- Drop `python3Packages.spsdk` from `python-packages.nix` and delete its module definition.
- Add a `python-aliases.nix` throw alias for `spsdk` to provide a clear error on use.
- Remove `spsdk` references from `spsdk-mcu-link` and `spsdk-pyocd` packaging inputs.

### Reviewed changes

Copilot reviewed 5 out of 5 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Removes the `spsdk` attribute from the Python package set. |
| pkgs/top-level/python-aliases.nix | Adds a throw alias to clearly signal `spsdk` removal to users. |
| pkgs/development/python-modules/spsdk/default.nix | Deletes the `spsdk` Python module derivation. |
| pkgs/development/python-modules/spsdk-pyocd/default.nix | Drops `spsdk` from inputs/check inputs after the removal. |
| pkgs/development/python-modules/spsdk-mcu-link/default.nix | Drops `spsdk` from inputs/check inputs after the removal. |

Comments suppressed due to low confidence (2)
**pkgs/development/python-modules/spsdk-pyocd/default.nix:57**
* The comment mentions a cyclic dependency with `spsdk`, but `spsdk` is being removed in this PR. This rationale is now misleading; please update it to reflect why checks remain disabled (or re-enable checks if they can run without `spsdk`).
```
    writableTmpDirAsHomeHook
  ];

  # Cyclic dependency with spsdk
  doCheck = false;
```
**pkgs/development/python-modules/spsdk-mcu-link/default.nix:61**
* The comment mentions a cyclic dependency with `spsdk`, but `spsdk` is being removed in this PR. This rationale is now misleading; please update it to reflect why checks remain disabled (or re-enable checks if they can run without `spsdk`).
```
    writableTmpDirAsHomeHook
  ];

  # Cyclic dependency with spsdk
  doCheck = false;
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
