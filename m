From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Sun, 05 Apr 2026 06:15:52 +0000
Message-ID: <504588.c4188376032@nixpkgs.nixlore.dev>
In-Reply-To: <504588@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#issuecomment-4188376032
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 Thanks for the thorough reviews! I've rebased onto latest master and updated to v0.4.0. Here's a summary of all changes:

### 1. Version 0.3.0 → 0.4.0
New release with updated hashes.

### 2. `stdenvNoCC` → `stdenv` (reverted from review round 2)
After investigating further, I found that `buildRustPackage` internally calls `stdenv.mkDerivation`, not `stdenvNoCC`. Additionally, `makeBinaryWrapper` requires a C compiler (it compiles a C stub). All comparable Rust GUI packages in nixpkgs (alacritty, zed-editor, lapce, rio, wezterm) use `stdenv`. We also need `stdenv.hostPlatform.isLinux` for the buildInputs guard.

### 3. `withGui` default: `stdenvNoCC.hostPlatform.isLinux` → `true` (reverted from review round 2)
v0.4.0 added macOS GUI support via Metal backend, which requires no additional dependencies. So `withGui` no longer needs to be Linux-only. Platform-specific dependencies (Vulkan, Wayland, X11) are guarded at the `buildInputs` level.

### 4. `assert withGui -> isLinux` removed
Follows from change 3 — the assertion is no longer correct with macOS GUI support.

### 5. `autoPatchelfHook` + `runtimeDependencies` → manual `patchelf --add-rpath` in `postFixup` (reverted from review round 3)
I surveyed 11 Rust GPU packages in nixpkgs: 10/11 use manual `patchelf --add-rpath` (alacritty, zed-editor, lapce, wezterm, sniffnet, etc.), only rio uses `autoPatchelfHook`. The manual approach is the dominant pattern because:
- `autoPatchelfHook` only searches `buildInputs`' `lib/` directories, which can miss libraries like `libgcc_s.so.1`
- `postFixup` runs after `shrink-rpath`, so manually added paths are preserved
- The target `.kasane-wrapped` is the real binary renamed by `makeBinaryWrapper`

### 6. `checkFeatures = [ ]` (new)
`buildRustPackage` defaults `checkFeatures` to `buildFeatures` ([source](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-package/default.nix#L71)). The `gui` feature only exists in the `kasane` crate, not in `kasane-core` or `kasane-tui`. Without this override, `cargo test -p kasane-core -p kasane-tui --features=gui` fails with an undefined feature error.

### 7. `mainProgram = "kasane"` restored (reverted from review round 1)
I checked the `buildRustPackage` source — it does **not** automatically set `meta.mainProgram` ([`default.nix` lines 178–182](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-package/default.nix#L178-L182) set `meta` without `mainProgram`, and `cargo-install-hook.sh` has no auto-detection). Comparable packages like rio also set `mainProgram` explicitly.

### 8. `buildInputs` guard: `withGui` → `withGui && stdenv.hostPlatform.isLinux`
Follows from change 3 — Vulkan/Wayland/X11/fontconfig are Linux-only. macOS GPU uses Metal (system framework), requiring no additional `buildInputs`.

### 9. nixfmt formatting
Adjusted string interpolation in `postFixup` to pass nixfmt-rfc-style (`treefmt` CI check).

---

Happy to discuss any of these further!
