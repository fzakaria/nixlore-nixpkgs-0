From: "hartmanfrost" <hartmanfrost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bambu-studio: build the device_page web bundle
Date: Fri, 18 Sep 2026 15:14:21 +0000
Message-ID: <564625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564625
X-GitHub-Login: hartmanfrost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`bambu-studio` applies `patches/no-device-web-node-download.patch`, which
deletes upstream's `device_page_build` CMake target wholesale, because that
target downloads Node.js + pnpm over the network at *configure* time and runs
`pnpm install && pnpm run build` at *build* time -- neither of which works in
the Nix sandbox. The patch says so itself: "only the web resource bundle
(resources/web/device_page/dist) is not produced."

That's a build-time workaround with a runtime cost: `share/BambuStudio/web/device_page/`
ships without a `dist/`, and opening Device -> `<printer>` -> **Filament
Manager** in the app throws a modal:
```
Error opening file .../web/device_page/dist/index.html: No such file or directory
```
This can't be fixed by bumping the package version either -- `.gitignore`
excludes `**/dist/` in the upstream repo, and the path 404s at the release
tag, so the bundle has never existed in the git tree it ships from. It has to
be built, offline, from the same source tree the C++ is built from.

Upstream users hit the identical breakage on their own AppImage/release
builds before Bambu started building the bundle in their release CI (which
has network access):
[bambulab/BambuStudio#10806](https://github.com/bambulab/BambuStudio/issues/10806) (closed, fixed upstream),
[#10710](https://github.com/bambulab/BambuStudio/issues/10710),
[#10742](https://github.com/bambulab/BambuStudio/issues/10742),
[#11216](https://github.com/bambulab/BambuStudio/issues/11216),
[#11237](https://github.com/bambulab/BambuStudio/issues/11237) (open). Upstream
PR [#10832](https://github.com/bambulab/BambuStudio/pull/10832) diagnosed the
same root cause and proposed committing the prebuilt `dist/` to git; a Bambu
maintainer closed it on 2026-07-20 once the `device_page` app had "been
reworked to build at compile time and is now packaged correctly in the
release builds" -- i.e. superseded by what's now the `device_page_build`
CMake target running in release CI, which has network access and nixpkgs
doesn't.

### What this PR does

Adds `passthru.devicePage`
(`pkgs/by-name/ba/bambu-studio/device-page.nix`), a small `stdenvNoCC`
derivation that builds just the `src/slic3r/GUI/DeviceWeb/device_page`
subtree with `fetchPnpmDeps` + `pnpmConfigHook` and `pnpm_10` (upstream's
`package.json` pins `"packageManager": "pnpm@10.12.1"`, the lockfile is
`lockfileVersion: 9.0`). It reuses `finalAttrs.src`/`version` from
`bambu-studio` itself -- no second source fetch -- so the frontend can never
drift from the C++ it's compiled next to.

It's wired in by copying the bundle in `postInstall`, not by a
wrapper/`symlinkJoin` around the finished package: `SLIC3R_FHS_RESOURCES` is
baked into the binary at *compile* time (`src/BambuStudio.cpp`, `#elif defined
SLIC3R_FHS`), so the bundle has to live inside `bambu-studio`'s own `$out` —
anything wrapped around the finished derivation is never consulted.
`doInstallCheck`/`installCheckPhase` asserts `dist/index.html` exists, so a
future change to this wiring (or to the upstream patch) fails the build
instead of silently shipping the modal again -- this package is `unfree`, so
Hydra doesn't build it and won't catch a regression on its own.

### Precedent followed

This is the standard nixpkgs shape for "compiled app embeds a separate
`fetchPnpmDeps`/`pnpmConfigHook` frontend built from its own `src`":

- `pkgs/by-name/vi/vikunja/{package,frontend}.nix` -- separate file in the
  package directory, `frontend.nix` takes plain `src`/`version` args,
  `package.nix` calls it as `callPackage ./frontend.nix { inherit (finalAttrs) src version; }`,
  `sourceRoot` points into a subdirectory of the shared `src`.
- `pkgs/by-name/ar/artalk/{package,frontend}.nix` -- same shape, and uses
  `stdenvNoCC` for the frontend derivation (a pure JS/TS build never invokes
  a compiler), which is what this PR follows instead of the plain `stdenv`
  vikunja/moonfire-nvr use.

## Things done

- [ ] Built with `nix-build` -- **partially**: only the new `devicePage` JS
      derivation was built (`nix-build -A bambu-studio.devicePage`), not the
      full `bambu-studio` package this PR is titled after; see verification
      below and caveats
- [ ] Tested basic functionality of all binary files -- **not done**: the JS
      bundle's output was inspected (`index.html`, `assets/index.{css,js}`,
      `img/` present at the expected paths), but the compiled `bambu-studio`
      binary loading it was not exercised on this branch; see caveats
- [ ] Made sure the derivation passes `nixpkgs-review` -- **not run**
      (`gh` isn't authenticated in this environment)
- [x] Checked that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- For non-root/sudo actions, tested the changes on:
  - [x] NixOS (build + evaluate only, same scope as above -- see caveats)
  - [ ] macOS -- N/A, `meta.platforms = lib.platforms.linux` (BambuStudio's
        Linux/FHS resource-path handling this PR relies on --
        `SLIC3R_FHS` -- is Linux-only; there's no Darwin build to break)
  - [ ] other Linux distributions -- not tested, no reason to expect
        distro-specific behavior since this is a sandboxed Nix build

## Verification actually performed

- Cloned `nixpkgs` master (`a15ff3450eb6...`, 2026-09-18) and branched off it.
- Confirmed `SLIC3R_FHS_RESOURCES` is still assigned exactly as described,
  by grepping the *realized* `bambu-studio.src` FOD on this checkout:
  `src/BambuStudio.cpp:8306` -- `boost::filesystem::path path_resources = SLIC3R_FHS_RESOURCES;`
  under `#elif defined SLIC3R_FHS`.
- Confirmed `resources/web/device_page/` is installed wholesale by the
  existing `install(DIRECTORY ${SLIC3R_RESOURCES_DIR}/ DESTINATION ${SLIC3R_FHS_RESOURCES} ...)`
  rule in the top-level `CMakeLists.txt`, and that in the git tree it
  contains only a `README.md` (no `dist/`, since that's gitignored and only
  ever produced by the CMake target this repo deletes) -- so the `cp -r`
  in `postInstall` creates a fresh `dist` directory next to that
  `README.md` and cannot end up nested inside a pre-existing one.
- Built **only** the new JS derivation in isolation (not the full package --
  that is a multi-hour C++ build and out of scope for this kind of
  change):
  ```
  NIXPKGS_ALLOW_UNFREE=1 nix-build -A bambu-studio.devicePage ./. \
    --arg config '{ allowUnfree = true; }' --no-out-link
  ```
  This ran `pnpm install --offline --ignore-scripts` against the fetched
  `pnpmDeps`, then `tsc -b && vite build`, and produced
  `$out/{index.html,assets/{index.css,index.js,index.js.map},img/}`.
  `pnpmDeps.hash = "sha256-4hpdGeC+SQgGZl0M6KI7Del2TErIU/T6cuza7/GNUE0="`
  built successfully unchanged on this master checkout (`pnpm_10` = 10.34.5
  here, same as when the hash was first generated, and `bambu-studio.src`'s
  hash is also unchanged) -- **no new hash was needed**.
- `nix-instantiate -A bambu-studio ./. --arg config '{ allowUnfree = true; }'`
  succeeds (evaluation only, per nixpkgs' unfree gate).
- Formatted with `nix-shell -p nixfmt-rfc-style --run 'nixfmt pkgs/by-name/ba/bambu-studio/*.nix'`.
- `grep -rln "bambu-studio\|BambuStudio" --include='*.nix' pkgs nixos | grep -v by-name/ba/bambu-studio`
  returns nothing: no other nixpkgs/NixOS file references this package, so
  there are no dependents to break.

### What was *not* verified on this branch (be honest about this)

- **The full `bambu-studio` build was not run on this branch**, because it is
  a multi-hour C++ compile. It *was* run on the author's machine from an
  overlay carrying the same `fetchPnpmDeps`/`pnpmConfigHook` derivation and
  the same `cp -r` `postInstall` wiring used here, against a full from-source
  `bambu-studio`. That build produced
  `share/BambuStudio/web/device_page/dist/index.html` (630 bytes, plus
  `assets/` and `img/`) at exactly the path the binary reads, which is the
  path the error message names. What was verified there is the file landing
  where the compiled-in `SLIC3R_FHS_RESOURCES` points; the Filament Manager
  tab was not clicked afterwards, so "the modal is gone" is an inference from
  the file being present, not an observation.
- The `installCheckPhase` guard is new in this PR and has not itself been
  exercised by a failing case on a real `bambu-studio` build.
- `nixpkgs-review` was not run (no authenticated `gh`/sandboxed review
  environment available here).
- No update script (`nix-update-script`) is added, unlike `vikunja`/`artalk`;
  `bambu-studio` doesn't have one at all currently, so there's nothing to
  extend. If a future version bump touches `pnpm-lock.yaml`, `pnpmDeps.hash`
  needs regenerating the usual way (`hash = lib.fakeHash;`, rebuild, copy the
  "got:" hash back in) -- this fails loudly as a fixed-output-derivation hash
  mismatch, never silently, so it can't produce a stale bundle. Note there's
  currently an open version bump, #561180, that only regenerates
  `no-device-web-node-download.patch`; whichever of the two lands second
  will need to redo this hash-regeneration step if the lockfile changed
  between versions.

cc @zhaofengli @dsluijk @miniharinn (current maintainers)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564625
base-commit: 7d6cffed66edc81baca08dd33baea55fef595c92
