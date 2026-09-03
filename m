From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Thu, 03 Sep 2026 19:10:57 +0000
Message-ID: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prerequisite #557920 has merged. Verification of an aarch64-linux build producing an x86_64-linux executable is in progress.

## Description of changes
Update `audacity` to 4.0.0, retain 3.7.9 as `audacity_3`, and provide `audacity_4` as an alias. Use Qt 6, the official source archive, and pinned offline dependencies. Supported libraries come from nixpkgs. Declare Expat explicitly and disable WebKit in wxWidgets.

On Darwin, build only the host architecture and use `stdenv.hostPlatform.darwinMinVersion`. Retain Qt bundling. Supply `NIX_QMLIMPORTSCANNER` and existing QML import directories. Pass `-no-strip` to `macdeployqt`; Nix performs final stripping.

Install the bundle under `$out/Applications` and provide `$out/bin/audacity`. Wrap only the application executable, not bundled framework libraries. Clear external Qt plugin/QML search paths to avoid loading a second Qt installation. Preserve FFmpeg/JACK runtime library paths. This incorporates @wegank’s bundling and layout recommendations.

Vendor the upstream patches in-tree, with their PR links beside each entry in `patches`:
- Framework arguments: https://github.com/musescore/muse_deps/pull/47
- Audacity deployment overrides: https://github.com/audacity/audacity/pull/12021
- Muse deployment overrides: https://github.com/musescore/muse_framework/pull/278
- Extra macdeployqt arguments: https://github.com/audacity/audacity/pull/12056

The unused bundling-disable patch from audacity/audacity#12026 is removed. No downstream CMake substitution is needed for deployment options.

Audacity 3 retains `strictDeps`, `__structuredAttrs`, and native wxWidgets for `wx-config`, as explicitly requested. These are the only differences from the moved master packaging; `rapidjson.patch` is byte-identical. Its deployment-target correction remains separate in #560876.

## Verification
- The promoted package built successfully on an M2 MacBook running macOS 15.6.1. `--long-version` and `--plugin-registration-self-test` passed, including Nyquist resource lookup.
- The user confirmed GUI runtime operation with a small recording in both Audacity 4.0.0 and Audacity 3.7.9 on the M2. Audacity 3 also built successfully from this PR with strict dependencies and structured attributes enabled.
- A Linux-hosted wrapper smoke test exercised the actual Darwin hooks: both entry points cleared conflicting Qt paths, preserved runtime library paths and arguments, and loaded an unwrapped bundled shared library.
- x86_64-linux, aarch64-linux, and aarch64-darwin evaluation passed. Formatting passed. Linux keeps automatic Qt wrapping. A full Linux build was verified earlier, not repeated for this promotion.

## Deployment warnings
The earlier bundled experiment logged macOS sandbox write denials during Qt deployment but exited successfully. The affected final frameworks were complete and matched a prior working bundled artifact. Repeated forced overwrites are a hypothesis, not a confirmed cause. Post-build file modes do not establish permissions at the time of failure. No security protections were disabled. Spotlight discovery remains unverified.

## Automation disclosure
OpenAI Codex assisted with implementation, upstream patches, validation, and PR text. Human review is required before merging.

The in-tree patch files are byte-identical to the previous normalized `fetchpatch2` outputs. All four apply to the release archive with zero fuzz. Linux and Darwin evaluation and the formatting check passed after vendoring.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559623
base-commit: 79a009c4550dbf06ed10a4bad935b71c3fd3f0ed
