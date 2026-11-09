From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] xtb: 6.7.1-unstable -> 6.8.0
Date: Mon, 09 Nov 2026 15:34:00 +0000
Message-ID: <585531.patch.38461c4af434@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/38461c4af434948c70e3d8ca273fc9ca77b37a36
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.8.8
---
 pkgs/by-name/xt/xtb/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/xt/xtb/package.nix b/pkgs/by-name/xt/xtb/package.nix
index 56d0fe6867ad..cdd6baf2ab62 100644
--- a/pkgs/by-name/xt/xtb/package.nix
+++ b/pkgs/by-name/xt/xtb/package.nix
@@ -28,17 +28,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xtb";
-  # No tagged release supports the tblite 0.6 / dftd4 4.2 API; the latest tag (6.7.1) targets
-  # tblite 0.3. Track master, which builds against the current grimme-lab stack packaged in nixpkgs
-  version = "6.7.1-unstable-2026-07-13";
+  version = "6.8.0";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "grimme-lab";
     repo = "xtb";
-    rev = "b31754bf3c7cccf8c242c469b03ae675e04bd608";
-    hash = "sha256-HLKSVP/U6rggFYE9l7e4rRBGxkdWCmiYf/KpsQmF3Yw=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-vym5FptwF3F1fedcQrpOYBoSi05PX6kKSgJIvMSZGTk=";
   };
 
   # The `solve`/`solve4` eigensolvers size the DSYGVD workspace from a `LWORK = -1` query.
@@ -92,15 +90,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
-      "--version=branch"
-      "--version-regex=v(\\d.*)"
+      "--version-regex"
+      "v(\\d.*)"
     ];
   };
 
   meta = {
     description = "Semiempirical Extended Tight-Binding Program Package";
     homepage = "https://github.com/grimme-lab/xtb";
-    # changelog = "https://github.com/grimme-lab/xtb/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/grimme-lab/xtb/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [
       GaetanLepage
