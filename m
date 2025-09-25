From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] harlequin: pin textual to 5.3.0 to fix runtime
Date: Thu, 25 Sep 2025 15:46:09 +0000
Message-ID: <446069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446069
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current harlequin is failing at runtime with:

```
╭─────────────────────────────────────────────── Traceback (most recent call last) ────────────────────────────────────────────────╮
│ /nix/store/k85brz40sqhaidwxarpcwhx58cfqx7wi-harlequin-2.1.2/lib/python3.13/site-packages/harlequin/components/data_catalog/__ini │
│ t__.py:168 in on_focus                                                                                                           │
│                                                                                                                                  │
│   165 │                                                                                                                          │
│   166 │   def on_focus(self) -> None:                                                                                            │
│   167 │   │   try:                                                                                                               │
│ ❱ 168 │   │   │   active_widget = self.query_one(f"#{self.active}").children[0]                                                  │
│   169 │   │   except NoMatches:                                                                                                  │
│   170 │   │   │   self.database_tree.focus()                                                                                     │
│   171 │   │   else:                                                                                                              │
│                                                                                                                                  │
│ ╭──────────────── locals ─────────────────╮                                                                                      │
│ │ self = DataCatalog(classes='hide-tabs') │                                                                                      │
│ ╰─────────────────────────────────────────╯                                                                                      │
╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
InvalidQueryFormat: Unable to parse '#' as a query; check for syntax errors
```

As mentioned by project maintainer, this is due to the version of textual used (6.1.0).

https://github.com/tconbeer/harlequin/issues/841

I found that it works fine with 5.3.0 so I temporarily pin it until harlequin gets updated to use more recent versions.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446069
base-commit: 54ce213af5829c39a4d370bd6422b8960b037e1e
