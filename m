From: "mmc" <nixpkg.concur071@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spectral-mic: 0.8.0 -> 0.9.0
Date: Wed, 26 Aug 2026 19:36:34 +0000
Message-ID: <556816.patch.475a3985d478@nixpkgs.nixlore.dev>
In-Reply-To: <556816@nixpkgs.nixlore.dev>
References: <556816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556816/commits/475a3985d478ceb758ca5b29af28f13ae286cdd7
X-GitHub-Login: mmclinton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/mmc/spectral/src/tag/v0.9.0/CHANGELOG.md

The GUI's Help links shell out to xdg-open as of this release, so the
wrapper gains xdg-utils on PATH, matching upstream's own Nix package.
---
 pkgs/by-name/sp/spectral-mic/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
index 702ede9af6b9..53ae49bab9aa 100644
--- a/pkgs/by-name/sp/spectral-mic/package.nix
+++ b/pkgs/by-name/sp/spectral-mic/package.nix
@@ -12,6 +12,7 @@
   libxrandr,
   fontconfig,
   pipewire,
+  xdg-utils,
   versionCheckHook,
 }:
 let
@@ -29,7 +30,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spectral-mic";
-  version = "0.8.0";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -38,10 +39,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mmc";
     repo = "spectral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2HaTOLhHVLYKnEsWjvLf1GqPvtBdrjotG1kZj9mbwkk=";
+    hash = "sha256-Uq/Xc6OzHitsUq2gawuRX8qZ52XGIGhXxV9BC+QXGig=";
   };
 
-  cargoHash = "sha256-OMrYfPQim9H178LnRUg2Ues9Nf2txz4u+tEddrllKME=";
+  cargoHash = "sha256-xtLPe7kasHoSQl3Q/7iRSLjLeMMY9w1aw2yupTBDS00=";
 
   nativeBuildInputs = [
     pkg-config
@@ -60,8 +61,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 assets/spectral.png $out/share/icons/hicolor/512x512/apps/page.codeberg.mmc.Spectral.png
     install -Dm644 THIRD-PARTY.md $out/share/licenses/spectral-mic/THIRD-PARTY.md
 
+    # The GUI shells out to xdg-open for its Help links; hosts without
+    # xdg-utils would otherwise fail the spawn silently.
     wrapProgram $out/bin/spectral \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath dlopenLibs}"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath dlopenLibs}" \
+      --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
