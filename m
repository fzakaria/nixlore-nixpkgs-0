From: "ljxfstorm" <ljxf.storm@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gemini-cli-bin: 0.34.0 -> 0.36.0
Date: Fri, 03 Apr 2026 16:40:48 +0000
Message-ID: <506338.patch.ae0783dd07d1@nixpkgs.nixlore.dev>
In-Reply-To: <506338@nixpkgs.nixlore.dev>
References: <506338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506338/commits/ae0783dd07d17152795ce8485f59d5f9b8b1813a
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched from the standalone JS release to a bundle zip, splitting the `gemini.js` into multiple chunks.
Migrate to `fetchzip` and move Nix-specific modifications into a loop over chunks in `patchPhase`.
---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 52 ++++++++++++++--------
 1 file changed, 34 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index 98c0a97b8a20..b805e04eeac4 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenvNoCC,
-  fetchurl,
+  fetchzip,
   nodejs,
   sysctl,
   writableTmpDirAsHomeHook,
@@ -11,15 +11,14 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gemini-cli-bin";
-  version = "0.34.0";
+  version = "0.36.0";
 
-  src = fetchurl {
-    url = "https://github.com/google-gemini/gemini-cli/releases/download/v${finalAttrs.version}/gemini.js";
-    hash = "sha256-Qfol6zATjVK6d4gfA6ql3aVwjqRE7NAYqg5YTyEVDHk=";
+  src = fetchzip {
+    url = "https://github.com/google-gemini/gemini-cli/releases/download/v${finalAttrs.version}/gemini-cli-bundle.zip";
+    hash = "sha256-wu+QZ5roBNY1mwtte+7opKFBRdOCXONW95UEJ7M3gJI=";
+    stripRoot = false;
   };
 
-  dontUnpack = true;
-
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -31,24 +30,41 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ripgrep
   ];
 
+  patchPhase = ''
+    runHook prePatch
+
+    # chunk filenames contain unpredictable hashes, use glob to iterate
+    for chunk in ./chunk-*.js; do
+
+      # disable auto-update
+      if grep -q 'enableAutoUpdate: {' "$chunk"; then
+        sed -i '/enableAutoUpdate: {/,/}/ s/default: true/default: false/' "$chunk"
+      fi
+
+      # use `ripgrep` from `nixpkgs`, more dependencies but prevent downloading incompatible binary on NixOS
+      # this workaround can be removed once the following upstream issue is resolved:
+      # https://github.com/google-gemini/gemini-cli/issues/11438
+      if grep -q 'await resolveExistingRgPath();' "$chunk"; then
+        substituteInPlace "$chunk" \
+          --replace-fail 'const existingPath = await resolveExistingRgPath();' 'const existingPath = "${lib.getExe ripgrep}";'
+      fi
+
+    done
+
+    runHook postPatch
+  '';
+
   installPhase = ''
     runHook preInstall
 
-    local dest="$out/lib/gemini/gemini.js"
-    install -Dm644 "$src" "$dest"
-
-    # disable auto-update
-    sed -i '/enableAutoUpdate: {/,/}/ s/default: true/default: false/' "$dest"
+    local bundleDir="$out/lib/gemini"
 
-    # use `ripgrep` from `nixpkgs`, more dependencies but prevent downloading incompatible binary on NixOS
-    # this workaround can be removed once the following upstream issue is resolved:
-    # https://github.com/google-gemini/gemini-cli/issues/11438
-    substituteInPlace "$dest" \
-      --replace-fail 'const existingPath = await resolveExistingRgPath();' 'const existingPath = "${lib.getExe ripgrep}";'
+    mkdir -p "$bundleDir"
+    cp -aT . "$bundleDir"
 
     makeWrapper "${lib.getExe nodejs}" "$out/bin/gemini" \
       --add-flags "--no-warnings=DEP0040" \
-      --add-flags "$dest"
+      --add-flags "$bundleDir/gemini.js"
 
     runHook postInstall
   '';
