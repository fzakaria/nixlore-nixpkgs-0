From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Tue, 07 Apr 2026 02:06:31 +0000
Message-ID: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from: #271037

## Summary

Some Qt applications in nixpkgs crash when Qt loads GTK integration and GTK tries to instantiate its own GSettings schemas, most visibly in the GTK file chooser path.

Typical failures look like:

- `Settings schema 'org.gtk.Settings.FileChooser' is not installed`
- `No GSettings schemas are installed on the system`

The root cause is that GTK 3 library code directly constructs `GSettings` objects for its own schemas, while those schemas live in package-specific paths in nixpkgs instead of a global location like `/usr/share`. `wrapGAppsHook3` often masks the issue by extending `XDG_DATA_DIRS`, but Qt applications wrapped only with `wrapQtAppsHook` can still hit the crash depending on the runtime environment.

## Solution

Patch GTK 3 itself so that when GTK asks for one of its own internal schemas, it:

1. looks in the normal default schema source first
2. if the schema is missing there, falls back to GTK's own packaged schema directory
3. keeps the default schema source as the fallback source's parent so overrides and schema references continue to work

That parent relationship is intentional. It does not change the default-first lookup order, because the target schema is still looked up in the fallback source with `recursive = FALSE`, but it allows fallback-loaded schemas to resolve references through the default source[^1].

[^1]: https://docs.gtk.org/gio/ctor.SettingsSchemaSource.new_from_directory.html#description

This covers the crash-relevant GTK library schemas:

- `org.gtk.Settings.FileChooser`
- `org.gtk.Settings.ColorChooser`
- `org.gtk.Settings.EmojiChooser`

The fix is deliberately scoped to GTK's own internal schemas rather than arbitrary third-party schemas.

### Default-first approach

A hardcoded-first patch would make GTK's packaged schema win even when the schema is already available through the normal default source, and it could weaken environment-driven override behavior. @jtojnar [called this out](https://github.com/NixOS/nixpkgs/pull/271037#discussion_r1409920197) on the earlier draft PR and suggested checking the default source first, then falling back to the hardcoded path only when needed. This PR follows that approach.

### Automation

The PR also extends `makeHardcodeGsettingsPatch` with an opt-in default-first mode and uses it for `gtk3` so future GTK updates can regenerate the patch without losing these semantics.

The generated patch currently also includes GTK demo and example callsites because the helper runs over the GTK source tree. Those hunks are not needed for the original Qt crash, but they are harmless and kept to avoid adding extra helper complexity in this change.

## Testing

I tested 3 previously crashing applications against the patched `gtk3`:

- `brewtarget`[^2] no longer crashed when run with a deliberately stripped `XDG_DATA_DIRS`, while the unpatched nixpkgs build still did
- `scribus`[^3] also stopped crashing on startup, while the unpatched nixpkgs (nixos-25.11) build still crashed
- `ovito` doesn't crash when launching filechooser with these changes. confirmed the crash on master.

[^2]: tested before https://github.com/NixOS/nixpkgs/commit/e7b6af9d4f189e1fc58eec32c01529dc6a05fe43 landed
[^3]: tested before https://github.com/NixOS/nixpkgs/commit/23b5ac11e2181d087c884c6426591d7fdeb0962b

You can download the pre-built `ovito` from this PR to test:
```sh
nix-store -r /nix/store/04czs9mrbmhzdlwspw8i2r0wc1nqn90n-ovito-3.15.2/bin/ovito \
  --option substituters 'https://ilkecan.cachix.org https://cache.nixos.org/' \
  --option trusted-public-keys '
  ilkecan.cachix.org-1:hXb7Vo9EzaXiEb0elvG6Tt5TrP3zrcadyoX8c+lbeCY=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
```
## Follow-up cleanup
After this lands, we should audit recent wrapGAppsHook3 additions on Qt packages and remove the ones that were only added to work around GTK's internal schema lookup failures. This should be done selectively, since some packages may still need wrapGAppsHook3 for unrelated runtime data.

### Relevant issues & PRs (not comprehensive)
- https://github.com/NixOS/nixpkgs/issues/487961
- https://github.com/NixOS/nixpkgs/issues/495741
- https://github.com/NixOS/nixpkgs/issues/507195
- https://github.com/NixOS/nixpkgs/issues/467783
- https://github.com/NixOS/nixpkgs/issues/477406
- https://github.com/NixOS/nixpkgs/issues/275229
- https://github.com/NixOS/nixpkgs/issues/87667
- https://github.com/NixOS/nixpkgs/issues/149812
- https://github.com/NixOS/nixpkgs/issues/494628
- https://github.com/NixOS/nixpkgs/issues/476717
- https://github.com/NixOS/nixpkgs/issues/467263
- https://github.com/NixOS/nixpkgs/issues/469503
- https://github.com/NixOS/nixpkgs/issues/466563
- https://github.com/NixOS/nixpkgs/issues/465126
- https://github.com/NixOS/nixpkgs/issues/481053
- https://github.com/NixOS/nixpkgs/issues/470670
- https://github.com/NixOS/nixpkgs/issues/489056
- https://github.com/NixOS/nixpkgs/issues/456998
- https://github.com/NixOS/nixpkgs/issues/466765
- https://github.com/NixOS/nixpkgs/issues/463087
- https://github.com/NixOS/nixpkgs/issues/463016
- https://github.com/NixOS/nixpkgs/issues/397600
- https://github.com/NixOS/nixpkgs/issues/385645
- https://github.com/NixOS/nixpkgs/issues/192247
- https://github.com/NixOS/nixpkgs/issues/247724
- https://github.com/NixOS/nixpkgs/issues/193985
- https://github.com/NixOS/nixpkgs/issues/101202
- https://github.com/NixOS/nixpkgs/issues/111368
- https://github.com/NixOS/nixpkgs/issues/93246
- https://github.com/NixOS/nixpkgs/issues/83544
- https://github.com/NixOS/nixpkgs/issues/83699
- https://github.com/NixOS/nixpkgs/issues/50985
- https://github.com/NixOS/nixpkgs/issues/2295
- https://github.com/NixOS/nixpkgs/pull/507382
- https://github.com/NixOS/nixpkgs/pull/484819
- https://github.com/NixOS/nixpkgs/pull/307132#issuecomment-2174679234
- https://github.com/NixOS/nixpkgs/pull/493433
- https://github.com/NixOS/nixpkgs/pull/494886
- https://github.com/NixOS/nixpkgs/pull/498106
- https://github.com/NixOS/nixpkgs/pull/482811
- https://github.com/NixOS/nixpkgs/pull/476769
- https://github.com/NixOS/nixpkgs/pull/399610#issuecomment-2816691374
- https://github.com/NixOS/nixpkgs/pull/483099#pullrequestreview-3728782444
- https://github.com/NixOS/nixpkgs/pull/415737
- https://github.com/NixOS/nixpkgs/pull/405950
- https://github.com/NixOS/nixpkgs/pull/368786#issuecomment-2676268692
- https://github.com/NixOS/nixpkgs/pull/372614#issuecomment-2585603202
- https://github.com/NixOS/nixpkgs/pull/357400
- https://github.com/NixOS/nixpkgs/pull/293007
- https://github.com/NixOS/nixpkgs/pull/290977
- https://github.com/NixOS/nixpkgs/pull/300437
- https://github.com/NixOS/nixpkgs/pull/206051#discussion_r1048968232
- https://github.com/NixOS/nixpkgs/pull/208426
- https://github.com/NixOS/nixpkgs/pull/140470
- https://github.com/NixOS/nixpkgs/pull/84449
- https://github.com/NixOS/nixpkgs/pull/210988
- https://github.com/NixOS/nixpkgs/pull/148646#issuecomment-1193370681
- https://github.com/NixOS/nixpkgs/pull/185019
- https://github.com/NixOS/nixpkgs/pull/92630#issuecomment-658431654
- https://github.com/NixOS/nixpkgs/pull/83701#issuecomment-605669787
- https://github.com/NixOS/nixpkgs/pull/6278#discussion_r24401947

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/507455
base-commit: ec96a9850d6642a4a0507995912009a2dc2ce0e1
