From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.toggable-term-nvim: 0-unstable-2026-10-05 -> 0-unstable-2026-10-11
Date: Sun, 11 Oct 2026 16:34:41 +0000
Message-ID: <572881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572881
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps **`vimPlugins.toggable-term-nvim`** to current upstream `main`:

| | old | new |
| --- | --- | --- |
| version | `0-unstable-2026-10-05` | `0-unstable-2026-10-11` |
| rev | `713633355ced060f5337e6ce5271db67367bbf16` | `f16258898a1fe879ad69402edeb9915518cd691b` |

- upstream: <https://github.com/sergioia-dev/toggable-term-nvim>
- license: MIT (unchanged)
- upstream publishes no tags, so the pin is a dated commit — `0-unstable-2026-10-11`

Upstream is 2 commits ahead since the packaged revision, adding a background
mode and the settings that configure it (`Adding Background initialization`,
`Updating with new setting`). All seven changed files are inside `lua/` and the
README; the touched modules are `init`, `config`, `core`, `floating`,
`horizontal` and `vertical`.

Nothing besides the three fields above changes: this attribute has no block in
`overrides.nix` and needs none (no runtime dependencies, no commands to assert).

This PR is two commits, so that the version bump keeps a commit of its own:

* **`vimPlugins.toggable-term-nvim: 0-unstable-2026-10-05 -> 0-unstable-2026-10-11`** —
  the bump and nothing else.
* **`vimPlugins: fix ordering of two vim-plugin-names entries`** — `vim-plugins-updater`
  orders `vim-plugin-names` by normalized plugin name (case-sensitive, `.` replaced
  by `-`). Two entries on master are not in that order, so the updater relocated
  them along with their `generated.nix` blocks (`anoopkcn/filemarks.nvim` and
  `whatyouhide/vim-textobj-xmlattr`). No entry is added, removed or modified — both
  files hold exactly the same lines as before, only in a different position, so this
  commit changes no derivation. It is the same incidental reordering that was split
  out of the `vimPlugins.vim-dadbod-manager-ui` addition rather than carried in it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. — no NixOS test applies to a Vim plugin.
  - [ ] [Package tests] at `passthru.tests`. — none defined; the build instead runs
    the Neovim require check (see Verification).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. — not applicable.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. — not run: this
  attribute is not referenced by any other package, so there are no dependents to rebuild.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`. — not
  applicable, a Vim plugin ships no binaries.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. — not applicable, routine
    unstable bump of a plugin with no Nixpkgs-facing interface.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module. — not applicable.
  - [ ] Module update: when the change is significant. — not applicable.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Verification
```
$ nix-build -A vimPlugins.toggable-term-nvim --no-out-link
/nix/store/mdhf1zpfsvvwrp37xns7gn27624is7y9-vimplugin-toggable-term-nvim-0-unstable-2026-10-11
```
The build's `neovimRequireCheckHook` imports every module under `lua/`, so it
exercises the new code paths added upstream:
```
Executing neovimRequireCheckHook
Attempting to require module: toggable_term
Successfully required module: toggable_term
Attempting to require module: toggable_term.config
Successfully required module: toggable_term.config
Attempting to require module: toggable_term.horizontal
Successfully required module: toggable_term.horizontal

======================================================
Require check succeeded for the following modules:
  - toggable_term.vertical
  - toggable_term.floating
  - toggable_term.core
  - toggable_term
  - toggable_term.config
  - toggable_term.horizontal
All lua modules were checked.
======================================================
```
The fixed-output hash is what validates the new revision: `nix-build` fetches,
unpacks and hashes the new source, so a wrong or stale `rev`/`hash` pair fails
before any check hook runs.

The two commits together reproduce the updater's full output
(`git diff --stat master..HEAD` = 62 lines in `generated.nix`, 4 in
`vim-plugin-names`), and `git diff --stat` is empty afterwards.

## AI disclosure

Separately from the commits: agentic AI assistance (`Pi` 0.86.1, driven by the
`deepseek-flash` model) was used to run `vim-plugins-updater --no-commit update
toggable-term-nvim`, to split the incidental `vim-plugin-names` reordering into
its own commit, and to run the build quoted above. Every commit in this PR
carries an `Assisted-by: Pi 0.86.1 (deepseek-flash)` trailer. A person reviewed
the diff and the verification output and is accountable for this contribution,
per the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572881
base-commit: f208d74d250d61d30d29a1020b3a8f4749aaa77e
