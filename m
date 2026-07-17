From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actual-server: fix build on Darwin
Date: Fri, 17 Jul 2026 04:52:42 +0000
Message-ID: <542813.patch.c7b2ad1cf7b3@nixpkgs.nixlore.dev>
In-Reply-To: <542813@nixpkgs.nixlore.dev>
References: <542813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542813/commits/c7b2ad1cf7b31f8c371fe82680b2d381def6c02b
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
---
 pkgs/by-name/ac/actual-server/package.nix | 25 +++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index d0d4ebb7270e..a11b9a1db2bc 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -93,6 +93,31 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Disable the install script for sharp to prevent it from trying to download binaries
     cat <<< $(${lib.getExe jq} '.dependenciesMeta."sharp".built = false' ./package.json) > ./package.json
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Nix may rename `themes` to avoid a collision with `Themes` on
+    # case-insensitive Darwin filesystems.
+    themesDir=packages/component-library/src/themes
+    caseHackThemesDir=$(find packages/component-library/src -maxdepth 1 -type d -name 'themes~nix~case~hack~*' -print -quit)
+    if [ -n "$caseHackThemesDir" ]; then
+      themesDir=$caseHackThemesDir
+      if [ ! -e packages/component-library/src/themes ]; then
+        ln -s "$(basename "$caseHackThemesDir")" packages/component-library/src/themes
+      fi
+    fi
+
+    mkdir -p packages/desktop-client/src/style/themes
+    cp \
+      "$themesDir"/dark.css \
+      "$themesDir"/light.css \
+      "$themesDir"/midnight.css \
+      "$themesDir"/palette.css \
+      packages/desktop-client/src/style/themes/
+    substituteInPlace packages/desktop-client/src/style/theme.tsx \
+      --replace-fail "@actual-app/components/themes/dark.css?inline" "./themes/dark.css?inline" \
+      --replace-fail "@actual-app/components/themes/light.css?inline" "./themes/light.css?inline" \
+      --replace-fail "@actual-app/components/themes/midnight.css?inline" "./themes/midnight.css?inline" \
+      --replace-fail "@actual-app/components/themes/palette.css?inline" "./themes/palette.css?inline"
   '';
 
   buildPhase = ''
