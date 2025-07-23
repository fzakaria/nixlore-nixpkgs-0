From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] _1password-gui: update.sh improvements
Date: Wed, 23 Jul 2025 06:32:18 +0000
Message-ID: <427655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427655
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Handle the macOS Beta channel app-updates feed
  (This is a known issue to the upstream)
- Handle OS specific updates
  When the upstream releases an update for only one OS, handle it
  gracefully and also include a notice in parens for the commit message:
  e.g. `_1password-gui: 1.2.2 -> 1.2.3 (darwin only)`
```
% jq '.stable.darwin.version = "8.11.0"' sources.json | sponge sources.json
% git diff sources.json
diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
index 422568cd31e7..011713034f72 100644
--- a/pkgs/by-name/_1/_1password-gui/sources.json
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -14,7 +14,7 @@
       }
     },
     "darwin": {
-      "version": "8.11.2",
+      "version": "8.11.0",
       "sources": {
         "x86_64": {
           "url": "https://downloads.1password.com/mac/1Password-8.11.2-x86_64.zip",
% env UPDATE_NIX_ATTR_PATH=_1password-gui bash -x update.sh
+ set -euo pipefail
+ REPOLOGY_PROJECT_URI=https://repology.org/api/v1/project/1password
+ APP_UPDATES_URI_BASE=https://app-updates.agilebits.com/check/2/99/aarch64/OPM8/en/0/A1
[... cut ...]
+ num_updates=1
+ ((  num_updates == 0  ))
+ ((  num_updates == 1  ))
++ cut -d / -f 2
+ os=darwin
+ os_specific_update=' (darwin only)'
+ ./update-sources.py stable/darwin/8.11.2
+ cat
[
  {
    "attrPath": "_1password-gui",
    "oldVersion": "8.11.0",
    "newVersion": "8.11.2 (darwin only)",
    "files": [
      "/home/bdd/src/github/bdd/nixpkgs/pkgs/by-name/_1/_1password-gui/sources.json"
    ]
  }
]
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427655
base-commit: fc02ee70efb805d3b2865908a13ddd4474557ecf
