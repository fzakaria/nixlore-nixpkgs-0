From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Tue, 12 May 2026 04:03:58 +0000
Message-ID: <507754.c4427228391@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4427228391
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst — both root causes are local to the squash, neither needs much surgery.

**1. `substituteInPlace` for `libappindicator-sys` (the visible failure).**

The vendor layout from `cargoSetupHook` puts crates under `source-registry-0/`, not flat in `$cargoDepsCopy`:

```
$ ls "$cargoDepsCopy"
Cargo.lock  source-git-0…4  source-registry-0
$ find "$cargoDepsCopy" -name "*appindicator*" -maxdepth 4
…/source-registry-0/libappindicator-0.9.0
…/source-registry-0/libappindicator-sys-0.9.0
```

The glob `"$cargoDepsCopy"/libappindicator-sys-*/src/lib.rs` matches nothing, `nullglob` (set in stdenv `setup.sh`) drops it, and `substituteInPlace` is left with only the `--replace-fail …` options — hence the error.

**Strong recommendation: revert to `find -exec sed`** (what was here before the squash). It doesn't hard-code an internal vendor-dir layout that Cargo has already shifted once, and it keeps a single style with the `ferrous-opencc` block right above:

```nix
+ lib.optionalString stdenv.hostPlatform.isLinux ''
  find "$cargoDepsCopy" -path "*/libappindicator-sys-*/src/lib.rs" \
    -exec sed -i 's|libayatana-appindicator3.so.1|${libayatana-appindicator}/lib/libayatana-appindicator3.so.1|' {} +
'';
```

If you'd rather keep `substituteInPlace` per doronbehar's suggestion, the literal equivalent is:

```nix
+ lib.optionalString stdenv.hostPlatform.isLinux ''
  substituteInPlace "$cargoDepsCopy"/source-registry-0/libappindicator-sys-*/src/lib.rs \
    --replace-fail 'libayatana-appindicator3.so.1' '${libayatana-appindicator}/lib/libayatana-appindicator3.so.1'
'';
```

**2. `webkitgtk_6_0` → `webkitgtk_4_1`.**

This is a transitive FFI constraint: `tauri 2.10.2` pulls `wry → webkit2gtk-sys 2.0.2`, whose `build.rs` runs `pkg-config webkit2gtk-4.1` unconditionally. `webkitgtk_6_0` doesn't ship `webkit2gtk-4.1.pc`, so the build fails before linking. Upstream `wry`/`tauri` needs a release targeting the 6.0 ABI first, which isn't in Handy 0.8.3.

The Handy flake itself pins `webkitgtk_4_1`, so this restores the path that's been on the user-facing build all along. Re-testing the whole stack against a higher webkitgtk just to land this PR is more work than it buys.

With both reverts I get a clean `nix-build -A handy` on NixOS x86_64-linux.
