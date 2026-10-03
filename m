From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] racket-minimal: enable Darwin again
Date: Sat, 03 Oct 2026 18:40:42 +0000
Message-ID: <569922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569922
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Remove the obsolete Darwin exclusion from `racket-minimal`.

Commit e3d8f2c8eb3a70c524555ba0e67801b2aa9f8b37 ([#499158](https://github.com/NixOS/nixpkgs/pull/499158)) excluded Darwin after the Racket 9.1 update in [#496512](https://github.com/NixOS/nixpkgs/pull/496512), citing:

```text
checking size of void *... 0
Something has gone wrong getting the pointer size; see config.log
```

I reproduced this with nixpkgs at that commit on `aarch64-darwin`. The pointer-size probe compiled and linked successfully, but failed when executed:

```text
configure:6200: $? = 0
configure:6200: ./conftest
dyld: Library not loaded: /libz.1.dylib
configure:6200: $? = 134
```

Sortix `libz` had an incorrect Darwin dylib install name. This was subsequently fixed by 2059f74acd03767be9bd0149b904c6585146bb8f (`libz: fix dylib rpath on darwin`), which adds `fixDarwinDylibNames`. Applying only that library fix to the original nixpkgs revision makes Racket 9.1's configure succeed and report a pointer size of 8. No Racket source patch or cached pointer-size override is needed.

With this change, minimal Racket 9.3 builds and runs on `aarch64-darwin`, and all four package tests pass. The fresh checkout resolves to the same derivations built and tested during the investigation. A downstream offline Forge dependency environment and its runtime model checks also pass using the resulting minimal runtime.

## Verification

```sh
nix build --impure --no-link --print-out-paths -L --expr '
  let p = import ./. { system = "aarch64-darwin"; };
  in [ p.racket-minimal ] ++ builtins.attrValues p.racket-minimal.tests
'
```

- [x] `aarch64-darwin`: minimal Racket 9.3 builds and runs (`(9.3 chez-scheme)`).
- [x] Package tests: `write-greeting`, `get-version-and-variant`, `load-openssl`, `nix-write-script`.
- [x] `git diff --check`.
- [ ] Linux builds not rerun: this changes only platform metadata.
- [ ] `x86_64-darwin` not tested: current nixpkgs has dropped support for that platform.
- [ ] `nixpkgs-review` not run.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569922
base-commit: aac8f9c77503ec932e8b39ea0616400907415100
