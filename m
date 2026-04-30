From: "zacheryph" <zacheryph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: d2: libgbm in buildInputs without isLinux guard causes evaluation failure on aarch64-darwin
Date: Thu, 30 Apr 2026 15:58:03 +0000
Message-ID: <515101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515101
X-GitHub-Login: zacheryph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nixpkgs-unstable (tested against `ebc08544afa77957cc348ba72dc490ec73b87f68`, 2026-04-29)

### Describe the bug

`pkgs.d2` fails to evaluate on `aarch64-darwin` (and likely `x86_64-darwin`) because `libgbm` is listed in `buildInputs` without a `lib.optionals stdenv.hostPlatform.isLinux` guard. `mesa-libgbm` propagates `libdrm` as a build input, and `libdrm` is not available on Darwin, causing evaluation to fail.

This surfaces indirectly: home-manager's Darwin fonts module builds a `buildEnv` over all `home.packages` to collect fonts, which forces evaluation of every package — including `d2` — making the error appear to originate from home-manager rather than `d2` itself.

This was noted briefly in #442506 (comment by @ststefa), but without a fix or dedicated tracking.

### Steps to reproduce

```
nix eval nixpkgs#d2.outPath --system aarch64-darwin
```

Or, add `pkgs.d2` to `home.packages` in a home-manager Darwin configuration and run `home-manager switch`.

### Error

```
error: Refusing to evaluate package 'libdrm-2.4.131' in .../pkgs/by-name/li/libdrm/package.nix:69
because it is not available on the requested hostPlatform:
  hostPlatform.system = "aarch64-darwin"
  package.meta.platforms = [ ... "x86_64-linux" "aarch64-linux" ... ]
```

Full dependency chain:
```
d2 → buildInputs → mesa-libgbm → propagatedBuildInputs → libdrm
```

### Root cause

[pkgs/by-name/d2/d2/package.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/d2/d2/package.nix):

```nix
buildInputs = [
  libgbm                   # ← no isLinux guard
  playwright-driver.browsers
];
```

`libgbm` is only needed on Linux for Playwright's browser-based rendering. On Darwin, d2 builds and runs fine without it.

### Proposed fix

```nix
buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
  libgbm
  playwright-driver.browsers
];
```

### Workaround

Override `d2` in an overlay until this is fixed upstream:

```nix
(final: prev: {
  d2 = prev.d2.overrideAttrs (old: {
    buildInputs = final.lib.optionals final.stdenv.hostPlatform.isLinux (old.buildInputs or []);
  });
})
```

### Related

- #442506 — `libgbm` fails on aarch64-darwin (broader tracking issue for `libgbm` on Darwin)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515101
