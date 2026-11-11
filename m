From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] radicle-desktop: 0.17.0 -> 0.18.0
Date: Wed, 11 Nov 2026 09:16:06 +0000
Message-ID: <586630.patch.5f25f52ae123@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/5f25f52ae123606b027ce8814e4dadf1f6d443a1
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/desktop/CHANGELOG.md
(cherry picked from commit d3feadf27631339b77caa5c25e5fe271021f31be)
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 42 ++++++++++++++-------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index de887448533b..729fe7481b08 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -26,37 +26,49 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-desktop";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromRadicle {
-    seed = "seed.radicle.dev";
-    repo = "z4D5UCArafTzTQpDZNQRuqswh3ury";
-    tag = "releases/${finalAttrs.version}";
-    hash = "sha256-xp9+pAi529B5WAznRRVJExOlZp/qhPWztZJ5/NyxsIY=";
+    # seed.radicle.dev currently doesn't update its canonical release tags correctly
+    seed = "oak.radicle.garden";
+    repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
+    tag = "releases/desktop/${finalAttrs.version}";
+    nonConeMode = true;
+    sparseCheckout = [
+      "/.prettierrc"
+      "/desktop"
+      "/package-lock.json"
+      "/package.json"
+      "/shared"
+    ];
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse --short HEAD > $out/.git_head
       rm -rf $out/.git
     '';
+    hash = "sha256-quxuiqp1PC4Dq0m91kqHvNclIhMau8hWtA599OmbZyo=";
   };
 
   postPatch = ''
-    patchShebangs scripts/copy-katex-assets scripts/check-js scripts/check-rs
+    patchShebangs desktop/scripts/{copy-katex-assets,check-js,check-rs}
 
-    mkdir -p public/twemoji
-    cp -t public/twemoji -r -- ${finalAttrs.twemojiAssets}/assets/svg/*
-    : >scripts/install-twemoji-assets
+    mkdir -p desktop/public/twemoji
+    cp -t desktop/public/twemoji -r -- ${finalAttrs.twemojiAssets}/assets/svg/*
+    : >desktop/scripts/install-twemoji-assets
 
-    substituteInPlace scripts/check-rs \
+    substituteInPlace desktop/scripts/check-rs \
       --replace-fail "-Dwarnings" ""
   '';
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-gVKDUPkChjsZZS5+h1jfMuLekY40WRsvbxwqEw1IuTM=";
+    hash = "sha256-Cz6HoYGzMhVRwPUbw6S7Dh7FwNEO3r2xj7L8k332ZnE=";
   };
 
-  cargoHash = "sha256-ZkcnktTbvbiAPra+wgrm/xILZp1YBpsj0UFZ/AFzx1U=";
+  cargoHash = "sha256-Yt5MyWdVr5Ye0Pdh996pIyHFo/F68fEbQ7Suh634umw=";
+
+  cargoRoot = "desktop";
+  buildAndTestSubdir = "desktop";
 
   twemojiAssets = fetchFromGitHub {
     owner = "twitter";
@@ -104,6 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkPhase = ''
     runHook preCheck
 
+    pushd desktop
     export RAD_PASSPHRASE=""
     rad auth --alias test
     bins="tests/tmp/bin/heartwood/$HW_RELEASE"
@@ -115,6 +128,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     npm run test:unit
     scripts/check-js
     scripts/check-rs
+    popd
 
     runHook postCheck
   '';
@@ -128,8 +142,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Radicle desktop app";
-    homepage = "https://radicle.network/nodes/seed.radicle.dev/rad:z4D5UCArafTzTQpDZNQRuqswh3ury";
-    changelog = "https://radicle.network/nodes/seed.radicle.dev/rad:z4D5UCArafTzTQpDZNQRuqswh3ury/tree/CHANGELOG.md";
+    homepage = "https://radicle.network/nodes/seed.radicle.dev/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
+    changelog = "https://radicle.network/nodes/seed.radicle.dev/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/desktop/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     teams = [ lib.teams.radicle ];
