From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] euro-office-desktopeditors: fix nix-update
Date: Thu, 12 Nov 2026 09:12:43 +0000
Message-ID: <587074.patch.d340d0c2ddcb@nixpkgs.nixlore.dev>
In-Reply-To: <587074@nixpkgs.nixlore.dev>
References: <587074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587074/commits/d340d0c2ddcb0d9494e6af117b31c5a0dee6dec0
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../eu/euro-office-desktopeditors/package.nix    | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
index 5507441fe37a..139440379c54 100644
--- a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
+++ b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
@@ -88,10 +88,15 @@ let
   derivation = stdenv.mkDerivation (finalAttrs: {
     pname = "euro-office-desktopeditors";
     version = "9.3.6";
-    src = fetchurl {
-      url = "https://github.com/Euro-Office/DesktopEditors/releases/download/v${finalAttrs.version}/euro-office-euro-office_${sourceVersion finalAttrs.version}_amd64.deb";
-      hash = "sha256-+AWZ9ArJEoEEYBiLkWVoiwise+4zcl/2W7XOuXxay4E=";
-    };
+    src =
+      (fetchurl {
+        url = "https://github.com/Euro-Office/DesktopEditors/releases/download/v${finalAttrs.version}/euro-office-euro-office_${sourceVersion finalAttrs.version}_amd64.deb";
+        hash = "sha256-+AWZ9ArJEoEEYBiLkWVoiwise+4zcl/2W7XOuXxay4E=";
+      })
+      // {
+        # Hint for nix-update, only consider stable releases
+        tag = "refs/tags/v${finalAttrs.version}";
+      };
 
     unpackPhase = ''
       mkdir -p source
@@ -200,6 +205,9 @@ in
 buildFHSEnv (finalAttrs: {
   inherit (derivation) pname version;
 
+  # Expose the source on the wrapper for nix-update
+  src = derivation.src;
+
   targetPkgs = pkgs': [
     curl
     derivation
