From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radicle-desktop: 0.17.0 -> 0.18.0
Date: Mon, 09 Nov 2026 09:49:44 +0000
Message-ID: <585349.patch.89f98d51bc24@nixpkgs.nixlore.dev>
In-Reply-To: <585349@nixpkgs.nixlore.dev>
References: <585349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585349/commits/89f98d51bc2420c251e8ce1532898d47140135c9
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/oak.radicle.garden/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/desktop/CHANGELOG.md

0.18.0 is the first release built from the desktop/ folder of the
radicle-gui monorepo, so update.sh alone cannot produce this bump.
Sparse-check out what the build needs: the desktop and shared npm
workspaces, the root lockfile and .prettierrc, which check-js uses.
Run cargo, the tauri build and the checks from desktop/.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 23 +++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index 24ff845ca2ac..534129e88220 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -27,13 +27,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-desktop";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromRadicle {
     seed = "oak.radicle.garden";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
     tag = "releases/desktop/${finalAttrs.version}";
-    hash = "sha256-xp9+pAi529B5WAznRRVJExOlZp/qhPWztZJ5/NyxsIY=";
+    hash = "sha256-quxuiqp1PC4Dq0m91kqHvNclIhMau8hWtA599OmbZyo=";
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
@@ -41,7 +49,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
+  cargoRoot = "desktop";
+  buildAndTestSubdir = "desktop";
+
   postPatch = ''
+    cd desktop
     patchShebangs scripts/copy-katex-assets scripts/check-js scripts/check-rs
 
     mkdir -p public/twemoji
@@ -50,14 +62,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     substituteInPlace scripts/check-rs \
       --replace-fail "-Dwarnings" ""
+    cd ..
   '';
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-gVKDUPkChjsZZS5+h1jfMuLekY40WRsvbxwqEw1IuTM=";
+    hash = "sha256-Cz6HoYGzMhVRwPUbw6S7Dh7FwNEO3r2xj7L8k332ZnE=";
   };
 
-  cargoHash = "sha256-ZkcnktTbvbiAPra+wgrm/xILZp1YBpsj0UFZ/AFzx1U=";
+  cargoHash = "sha256-Yt5MyWdVr5Ye0Pdh996pIyHFo/F68fEbQ7Suh634umw=";
 
   twemojiAssets = fetchFromGitHub {
     owner = "twitter";
@@ -106,6 +119,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkPhase = ''
     runHook preCheck
 
+    pushd desktop
     export RAD_PASSPHRASE=""
     rad auth --alias test
     bins="tests/tmp/bin/heartwood/$HW_RELEASE"
@@ -117,6 +131,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     npm run test:unit
     scripts/check-js
     scripts/check-rs
+    popd
 
     runHook postCheck
   '';
