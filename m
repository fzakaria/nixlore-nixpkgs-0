From: "Nia" <hakase@litdevs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] raycast: update `meta.homepage`, add `meta.changelog`
Date: Thu, 17 Sep 2026 17:31:49 +0000
Message-ID: <564294.patch.660e918b7a3f@nixpkgs.nixlore.dev>
In-Reply-To: <564294@nixpkgs.nixlore.dev>
References: <564294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564294/commits/660e918b7a3f61669bb3f17cdd009e23f30fd334
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raycast/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 211a72058322..6b416a78432a 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -9,7 +9,7 @@
   undmg,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raycast";
   version = "2.4.1.0";
 
@@ -67,7 +67,10 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "Control your tools with a few keystrokes";
-    homepage = "https://raycast.app/";
+    homepage = "https://www.raycast.com";
+    changelog = "https://www.raycast.com/changelog/macos/${
+      lib.replaceString "." "-" (lib.versions.majorMinor finalAttrs.version)
+    }";
     license = lib.licenses.unfree;
     mainProgram = "raycast";
     maintainers = with lib.maintainers; [
@@ -80,4 +83,4 @@ stdenvNoCC.mkDerivation {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
