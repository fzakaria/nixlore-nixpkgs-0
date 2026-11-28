From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scarab: modernize
Date: Sat, 28 Nov 2026 18:15:20 +0000
Message-ID: <594666.patch.1d81fb841001@nixpkgs.nixlore.dev>
In-Reply-To: <594666@nixpkgs.nixlore.dev>
References: <594666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594666/commits/1d81fb84100161479ae0566fb8bf8799a4b1805f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scarab/package.nix | 35 +++++++++++++++++-------------
 pkgs/by-name/sc/scarab/update.sh   | 16 --------------
 2 files changed, 20 insertions(+), 31 deletions(-)
 delete mode 100755 pkgs/by-name/sc/scarab/update.sh

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index 6345f489760d..06e40dc16498 100644
--- a/pkgs/by-name/sc/scarab/package.nix
+++ b/pkgs/by-name/sc/scarab/package.nix
@@ -9,20 +9,25 @@
   icoutils,
   versionCheckHook,
   makeDesktopItem,
+  nix-update-script,
 }:
 
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: {
   pname = "scarab";
   version = "2.7.0.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "fifty-six";
     repo = "scarab";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-3sztodNIB05MHA2mMPAjizRHCjiOMYFNChsmXfQJq0I=";
   };
 
   patches = [
+    # drop on next release
     (fetchpatch2 {
       name = "fix-test-missing-shasum.patch";
       url = "https://github.com/fifty-six/Scarab/commit/581e86fefb457772d2d067f094b6dafcc49a4075.patch?full_index=1";
@@ -41,8 +46,13 @@ buildDotnetModule rec {
   testProjectFile = "Scarab.Tests/Scarab.Tests.csproj";
   executables = [ "Scarab" ];
 
-  runtimeDeps = [
-    bc
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ bc ])
+    "--run"
+    ". ${./scaling-settings.bash}"
   ];
 
   nativeBuildInputs = [
@@ -55,19 +65,14 @@ buildDotnetModule rec {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  postFixup = ''
-    # Icons for the desktop file
-    icotool -x $src/Scarab/Assets/omegamaggotprime.ico
+  postInstall = ''
+    icotool -x Scarab/Assets/omegamaggotprime.ico
 
     sizes=(256 128 64 48 32 16)
     for i in ''${!sizes[@]}; do
       size=''${sizes[$i]}x''${sizes[$i]}
-      install -D omegamaggotprime_''$((i+1))_''${size}x32.png $out/share/icons/hicolor/$size/apps/scarab.png
+      install -Dm644 omegamaggotprime_$((i+1))_''${size}x32.png $out/share/icons/hicolor/$size/apps/scarab.png
     done
-
-    wrapProgram "$out/bin/Scarab" \
-      --prefix PATH : "${lib.makeBinPath [ bc ]}" \
-      --run '. ${./scaling-settings.bash}'
   '';
 
   desktopItems = [
@@ -82,13 +87,13 @@ buildDotnetModule rec {
     })
   ];
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Hollow Knight mod installer and manager";
     homepage = "https://github.com/fifty-six/Scarab";
     downloadPage = "https://github.com/fifty-six/Scarab/releases";
-    changelog = "https://github.com/fifty-six/Scarab/releases/tag/v${version}";
+    changelog = "https://github.com/fifty-six/Scarab/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       huantian
@@ -97,4 +102,4 @@ buildDotnetModule rec {
     mainProgram = "Scarab";
     platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/sc/scarab/update.sh b/pkgs/by-name/sc/scarab/update.sh
deleted file mode 100755
index 9ec65acfe47c..000000000000
--- a/pkgs/by-name/sc/scarab/update.sh
+++ /dev/null
@@ -1,16 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts
-set -euo pipefail
-
-new_version="$(curl -s "https://api.github.com/repos/fifty-six/Scarab/releases?per_page=1" | jq -r '.[0].name')"
-new_version=${new_version#"v"}
-old_version="$(sed -nE 's/^\s*version = "([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+)";$/\1/p' ./default.nix)"
-
-if [[ "$new_version" == "$old_version" ]]; then
-    echo "Up to date"
-    exit 0
-fi
-
-update-source-version scarab "$new_version"
-
-$(nix-build . -A scarab.fetch-deps --no-out-link)
