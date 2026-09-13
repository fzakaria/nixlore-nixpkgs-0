From: "kimhappy" <kimhappy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] warp-terminal: preserve code signature on darwin
Date: Sun, 13 Sep 2026 18:03:19 +0000
Message-ID: <562967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562967
X-GitHub-Login: kimhappy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin the fixup phase rewrites the shebang of `Contents/Resources/bin/oz` from `#!/bin/bash` to a Nix store path. That file is sealed by the bundle's code signature, so the rewrite invalidates it and macOS refuses to launch Warp, reporting that the app is damaged and should be moved to the Trash. `dontPatchShebangs` avoids this; `/bin/bash` always exists on darwin.

Before:
```
$ codesign --verify --deep --strict result/Applications/Warp.app
result/Applications/Warp.app: a sealed resource is missing or invalid
file modified: result/Applications/Warp.app/Contents/Resources/bin/oz
```
After:
```
$ codesign --verify --deep --strict result/Applications/Warp.app   # exit 0
$ spctl -a -vvv -t exec result/Applications/Warp.app
result/Applications/Warp.app: accepted
source=Notarized Developer ID
origin=Developer ID Application: Denver Technologies, Inc (2BBY89MBSN)
```
Linux is untouched: `dontPatchShebangs` is set only on the darwin derivation.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality: Warp launches and runs normally from the
      rebuilt bundle, which it did not before this change.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562967
base-commit: 7fb378d005b901d5d77bceb4969da1ac9ac7633a
