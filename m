From: "dmezhnov" <dmezhnov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] knitcalc: init at 1.8.79+102
Date: Wed, 10 Jun 2026 21:02:12 +0000
Message-ID: <530513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530513
X-GitHub-Login: dmezhnov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

KnitCalc is a knitting calculator (MIT): gauge conversion, even distribution of increases/decreases, yarn estimation, project notes with photos. Flutter desktop app, built from source with `buildFlutterApplication` (all pub dependencies pinned via `pubspec.lock.json`, no git deps). Upstream: https://github.com/dmezhnov/knitcalc — I am the upstream author.

Pinned to `flutter341`: 3.41.9 is the version upstream builds with.

The jni plugin compiles `libdartjni.so` against JNI headers, hence `jdk17` in `nativeBuildInputs`; it is only exercised on Android at runtime.

### `pubspecLockFilePath`

The package sets `__structuredAttrs = true`, as nixpkgs-vet requires of new top-level packages — and that alone breaks `buildFlutterApplication`: it hands the lock to the build with `passAsFile`, which Nix ignores under structured attributes, so `$pubspecLockFilePath` is empty and the build fails in `configurePhase` with `ln: failed to create symbolic link pubspec.lock -> `. None of the 46 `buildFlutterApplication` or 11 `buildDartApplication` packages in the tree sets the flag today, so this package is the first to hit it.

Hence the one `env.pubspecLockFilePath = "${./pubspec.lock.json}";` line, with a comment — going through `env` is what survives structured attributes. The proper fix for the builder is #553331; once that lands, this line can go.

### Updated 2026-08-16

- added `strictDeps = true` and `__structuredAttrs = true` (NPV-164, NPV-166);
- `flutter` → `flutter341`, as the manual asks packages to pin a version;
- `rec` → the `finalAttrs` form;
- bumped 1.8.28+51 → 1.8.79+102 with a refreshed `pubspec.lock.json`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox))
- [x] Tested, as applicable: `result/bin/knitcalc --version` prints `knitcalc 1.8.79+102` and exits 0 with no display (the native runner answers before a window is created); the .desktop file, the AppStream metainfo and the 256×256 icon are installed; the calculator UI and window/icon association were checked under X.
- [ ] Tested compilation of all packages that depend on this change (new package, no dependants)
- [x] Tested basic functionality of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

The x86_64-linux build above is of the current 1.8.79+102 tree, run today; an earlier note in this description said only evaluation could be verified because pub.dev answered HTTP 403 to my network — that is fixed and no longer applies.

---

Disclosure for this pull request text, separate from the commits: written with Claude Code (claude-opus-5), reviewed by me before posting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530513
base-commit: 2c4cd4139ef1321c4c0f1d44db62640dd5fe3689
