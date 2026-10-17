From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-sq: 1.4.1 -> 1.5.0
Date: Sat, 17 Oct 2026 17:50:48 +0000
Message-ID: <575337.patch.1e75f447140b@nixpkgs.nixlore.dev>
In-Reply-To: <575337@nixpkgs.nixlore.dev>
References: <575337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575337/commits/1e75f447140bb770349b39b80987edf87f0fa0ff
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-sq/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index 0e33e8830caf..805447d2d3bc 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sequoia-sq";
-  version = "1.4.1";
+  version = "1.5.0";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-sq";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-sBmaSIzeDj5LHyS6zb46TXHH1mGidWFIs/RH6iu+TRY=";
+    tag = "sequoia-sq/v${finalAttrs.version}";
+    hash = "sha256-DLJ32QGFbCNcIDZnNAx+JCP7xvL+Qoy3Eju1/xCu/AA=";
   };
 
-  cargoHash = "sha256-OLlQFm+uLjL13+2NZjXVB8htl7FzRPDbrB5D4uH1AY4=";
+  cargoHash = "sha256-mYrDtPE010isOdGpq70sRzB02y9Tiiei0S1McOM4AVM=";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -60,20 +60,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "version";
 
   postInstall = ''
-    installManPage ${finalAttrs.env.ASSET_OUT_DIR}/man-pages/*.*
+    installManPage tool/${finalAttrs.env.ASSET_OUT_DIR}/man-pages/*.*
     installShellCompletion \
       --cmd sq \
-      --bash ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/sq.bash \
-      --fish ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/sq.fish \
-      --zsh ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/_sq
+      --bash tool/${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/sq.bash \
+      --fish tool/${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/sq.fish \
+      --zsh tool/${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/_sq
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=sequoia-sq/v(.*)" ];
+  };
 
   meta = {
     description = "Command line application exposing a useful set of OpenPGP functionality for common tasks";
     homepage = "https://sequoia-pgp.org/";
-    changelog = "https://gitlab.com/sequoia-pgp/sequoia-sq/-/blob/v${finalAttrs.version}/NEWS";
+    changelog = "https://gitlab.com/sequoia-pgp/sequoia-sq/-/blob/${finalAttrs.src.tag}/tool/NEWS";
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [
       doronbehar
