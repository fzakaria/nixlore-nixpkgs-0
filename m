From: "mmc" <nixpkg.concur071@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spectral-mic: 0.9.0 -> 0.10.0
Date: Fri, 30 Oct 2026 21:39:38 +0000
Message-ID: <581149.patch.6dc1cb5aba06@nixpkgs.nixlore.dev>
In-Reply-To: <581149@nixpkgs.nixlore.dev>
References: <581149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581149/commits/6dc1cb5aba0644fddb6a378872eef0c49a8527b8
X-GitHub-Login: mmclinton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/mmc/spectral/src/tag/v0.10.0/CHANGELOG.md
---
 pkgs/by-name/sp/spectral-mic/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
index c2b070e845b8..16d309305334 100644
--- a/pkgs/by-name/sp/spectral-mic/package.nix
+++ b/pkgs/by-name/sp/spectral-mic/package.nix
@@ -4,6 +4,7 @@
   fetchFromCodeberg,
   pkg-config,
   makeWrapper,
+  installShellFiles,
   libxkbcommon,
   wayland,
   libx11,
@@ -30,7 +31,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spectral-mic";
-  version = "0.9.0";
+  version = "0.10.0";
 
   __structuredAttrs = true;
 
@@ -38,15 +39,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mmc";
     repo = "spectral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Uq/Xc6OzHitsUq2gawuRX8qZ52XGIGhXxV9BC+QXGig=";
+    hash = "sha256-lHk4Tn7fYdc/emTat3x/Xs5h0bToFVr4zQ3P9w/Oe78=";
   };
 
-  cargoHash = "sha256-xtLPe7kasHoSQl3Q/7iRSLjLeMMY9w1aw2yupTBDS00=";
+  cargoHash = "sha256-pEUESRjdIYfYSAuIFrPnnCHVshVEAsyy7KxwojkUWlk=";
 
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
     makeWrapper
+    installShellFiles
   ];
 
   buildInputs = [
@@ -59,6 +61,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 assets/page.codeberg.mmc.Spectral.metainfo.xml $out/share/metainfo/page.codeberg.mmc.Spectral.metainfo.xml
     install -Dm644 assets/spectral.png $out/share/icons/hicolor/512x512/apps/page.codeberg.mmc.Spectral.png
     install -Dm644 THIRD-PARTY.md $out/share/licenses/spectral-mic/THIRD-PARTY.md
+    installManPage assets/spectral.1
+    installShellCompletion assets/spectral.{bash,fish,zsh}
 
     # The GUI shells out to xdg-open for its Help links; hosts without
     # xdg-utils would otherwise fail the spawn silently.
