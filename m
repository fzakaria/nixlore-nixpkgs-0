From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DMG unpack hook extracts APFS stream files, breaking bundle signatures on macOS
Date: Wed, 09 Sep 2026 10:30:22 +0000
Message-ID: <561556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561556
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem description

`7zz` extracts APFS alternate data streams as separate files matching `*:com.apple.*` when unpacking `.dmg` sources. This happens in the shared `_tryUnpackDmg` hook shipped with `_7zz`:

```bash
# pkgs/tools/archivers/7zz/setup-hook.sh
unpackCmdHooks+=(_tryUnpackDmg)
_tryUnpackDmg() {
    if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
    7zz x "$curSrc"
}
```

For macOS `.app` bundles, these stray files break bundle seal validation:

```
result/Applications/AppName.app: a sealed resource is missing or invalid
file added: ...:com.apple.provenance
```

Gatekeeper then rejects the app as "damaged" or "modified" on aarch64-darwin. Several packages currently work around this individually with:

```
postUnpack = "find . -name '*:com.apple.*' -delete";
```

(see e.g. `bbedit`, fixing #561545 there).

### Proposed solution

Move the cleanup into the shared hook itself, so every `.dmg`-unpacking package benefits automatically:

```bash
_tryUnpackDmg() {
    if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
    7zz x "$curSrc"
    find . -name '*:com.apple.*' -delete
}
```

I also considered passing `-sns-` to `7zz x` to suppress stream extraction outright, but `-sns` is documented as an archive-creation switch (storing NTFS ADS into WIM archives on `a`/`u` commands) — I could not confirm it has any effect on `x`/extract behaviour for APFS streams in a `.dmg`, so I'm not proposing it without someone verifying that empirically.

### Scope / rebuild impact

`grep -rl '_7zz' pkgs/` currently finds **55 packages** depending on `_7zz` as `nativeBuildInput`, all Darwin-only. That falls in the `10.rebuild-darwin: 11-100` range, which per CONTRIBUTING.md doesn't require `staging`. I don't have a Darwin machine myself, so I can't judge whether Darwin CI capacity or any of these 55 packages relies on the current (uncleaned) extraction behaviour in a way that would break.

Would Darwin maintainers prefer this go through `master` directly (with `nixpkgs-review rev HEAD` run beforehand), or should it go through `staging` regardless of the rebuild count, given Darwin runner constraints?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561556
