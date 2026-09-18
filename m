From: "Vladyslav Kovalenko" <hartman.frost@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bambu-studio: build the device_page web bundle
Date: Fri, 18 Sep 2026 15:14:22 +0000
Message-ID: <564625.patch.af24df29de9f@nixpkgs.nixlore.dev>
In-Reply-To: <564625@nixpkgs.nixlore.dev>
References: <564625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564625/commits/af24df29de9f6507521770b181c7f7cd2ce49ee2
X-GitHub-Login: hartmanfrost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's `device_page_build` CMake target downloads Node + pnpm at
configure time and runs `pnpm install`/`pnpm run build` at build time,
none of which works in the Nix sandbox. `no-device-web-node-download.patch`
therefore deletes that target, so `share/BambuStudio/web/device_page/`
has always shipped without a `dist/`.

At runtime this shows up as a modal, not a build failure: opening
Device -> <printer> -> Filament Manager throws

  Error opening file .../web/device_page/dist/index.html: No such file
  or directory

The bundle can't be pulled from git either: `.gitignore` excludes
`**/dist/`, and the path 404s at the release tag. It has to be built.
Upstream hit the same thing on their own AppImage/release builds:
bambulab/BambuStudio#10806 (fixed by building it in release CI, which
has network access), #10710, #10742, #11216, #11237.

Add `passthru.devicePage` (pkgs/by-name/ba/bambu-studio/device-page.nix),
a stdenvNoCC derivation that builds just the
src/slic3r/GUI/DeviceWeb/device_page subtree with
fetchPnpmDeps/pnpmConfigHook and pnpm_10 (upstream pins
"packageManager": "pnpm@10.12.1", lockfile is lockfileVersion 9.0),
reusing `finalAttrs.src`/`version` so the frontend can never drift from
the C++ it ships next to. It's symlinked into place in `postInstall`
because SLIC3R_FHS bakes the absolute resource path into the binary at
compile time (src/BambuStudio.cpp), so the bundle has to live inside
this derivation's own $out; a symlink is fine there since it's resolved
at runtime, not link time. `installCheckPhase` asserts dist/index.html
exists so the wiring can't silently regress.

Structure follows the current in-tree precedent for a compiled app
embedding a separate fetchPnpmDeps/pnpmConfigHook frontend built from
its own src: pkgs/by-name/vi/vikunja/{package,frontend}.nix (separate
file, `inherit (finalAttrs) src version`, sourceRoot into a subdir) and
pkgs/by-name/ar/artalk/{package,frontend}.nix (stdenvNoCC for the same
compiled-app-plus-pnpm-frontend shape).
---
 pkgs/by-name/ba/bambu-studio/device-page.nix | 65 ++++++++++++++++++++
 pkgs/by-name/ba/bambu-studio/package.nix     | 33 +++++++++-
 2 files changed, 97 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ba/bambu-studio/device-page.nix

diff --git a/pkgs/by-name/ba/bambu-studio/device-page.nix b/pkgs/by-name/ba/bambu-studio/device-page.nix
new file mode 100644
index 000000000000..cfb4cfae22f7
--- /dev/null
+++ b/pkgs/by-name/ba/bambu-studio/device-page.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenvNoCC,
+  nodejs,
+  pnpm_10,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+
+  # Passed in by package.nix as `inherit (finalAttrs) src version;`, so the
+  # frontend is always built from the exact same checkout as the C++ and can
+  # never drift from it.
+  src,
+  version,
+}:
+
+# stdenvNoCC: this is a pure JS/TS build, nothing here is ever compiled.
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bambu-studio-device-page";
+  inherit version src;
+
+  # The frontend is a subdirectory of the BambuStudio checkout, with its own
+  # package.json/pnpm-lock.yaml.
+  sourceRoot = "${finalAttrs.src.name}/src/slic3r/GUI/DeviceWeb/device_page";
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_10
+    pnpmConfigHook
+  ];
+
+  # pnpm 10, not the nixpkgs-default pnpm_11: upstream's package.json pins
+  # "packageManager": "pnpm@10.12.1" and the lockfile is lockfileVersion 9.0.
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    pnpm = pnpm_10;
+    fetcherVersion = 4;
+    hash = "sha256-4hpdGeC+SQgGZl0M6KI7Del2TErIU/T6cuza7/GNUE0=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm run build
+    runHook postBuild
+  '';
+
+  # vite.config.ts sets `base: './'` so the bundle loads over file://, which
+  # is how BambuStudio's embedded WebView opens it.
+  installPhase = ''
+    runHook preInstall
+    cp -r dist $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Prebuilt device_page (Filament Manager) web bundle for BambuStudio";
+    homepage = "https://github.com/bambulab/BambuStudio";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index a1ecd28f0552..691a622774a2 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  callPackage,
   fetchFromGitHub,
   cmake,
   ninja,
@@ -135,7 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/no-cereal.patch
     # Cmake 4 support
     ./patches/cmake.patch
-    # Disable nodejs
+    # Removes the `device_page_build` CMake target: it downloads Node + pnpm
+    # and runs `pnpm install`/`pnpm run build` at build time, which the
+    # sandbox can't do. `devicePage` below rebuilds that bundle offline and
+    # is wired back in through `postInstall`.
     ./patches/no-device-web-node-download.patch
   ];
 
@@ -232,8 +236,35 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     mv $out/LICENSE.txt $out/share/BambuStudio/LICENSE.txt
     mv $out/README.md $out/share/BambuStudio/README.md
+
+    # SLIC3R_FHS_RESOURCES ($out/share/BambuStudio) is baked into the binary
+    # at compile time (src/BambuStudio.cpp), so the bundle has to live inside
+    # *this* derivation's own $out. `web/device_page/` already exists at this
+    # point (it ships a README.md in the git tree; only `dist/` is gitignored
+    # and never produced), so only `dist` itself is added here.
+    mkdir -p $out/share/BambuStudio/web/device_page
+    cp -r --no-preserve=mode,ownership \
+      ${finalAttrs.passthru.devicePage} $out/share/BambuStudio/web/device_page/dist
+  '';
+
+  # Guards against a regression of the postInstall wiring above becoming
+  # silent: without it, the failure only shows up as a runtime modal box.
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    test -f "$out/share/BambuStudio/web/device_page/dist/index.html"
+    runHook postInstallCheck
   '';
 
+  passthru = {
+    # The device_page (Filament Manager) web bundle upstream's own
+    # `device_page_build` CMake target would otherwise produce; see the
+    # `no-device-web-node-download.patch` comment above.
+    devicePage = callPackage ./device-page.nix {
+      inherit (finalAttrs) src version;
+    };
+  };
+
   meta = {
     description = "PC Software for BambuLab's 3D printers";
     homepage = "https://github.com/bambulab/BambuStudio";
