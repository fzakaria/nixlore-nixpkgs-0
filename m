From: "onatustun" <git@onatustun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprmon: 0.0.15 -> 0.0.17
Date: Tue, 19 May 2026 17:07:48 +0000
Message-ID: <522005.patch.e7890a0c7a1f@nixpkgs.nixlore.dev>
In-Reply-To: <522005@nixpkgs.nixlore.dev>
References: <522005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522005/commits/e7890a0c7a1fec0eb8a62dae581798a4633d0717
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmon/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hy/hyprmon/package.nix b/pkgs/by-name/hy/hyprmon/package.nix
index 2c327def665d..a4afcc0f8cf5 100644
--- a/pkgs/by-name/hy/hyprmon/package.nix
+++ b/pkgs/by-name/hy/hyprmon/package.nix
@@ -1,27 +1,28 @@
 {
-  lib,
   buildGo126Module,
   fetchFromGitHub,
+  lib,
 }:
 buildGo126Module (finalAttrs: {
   pname = "hyprmon";
-  version = "0.0.15";
+  version = "0.0.17";
 
   src = fetchFromGitHub {
     owner = "erans";
     repo = "hyprmon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dcjEnxSQwXUPJ44gj7pVPQtZUkBXbqLvQgmhYvANz8o=";
+    hash = "sha256-1rtmToVveAkNRqPR1gDCYIOS+nM9Ag+3T5QYJmdtbEg=";
   };
 
-  vendorHash = "sha256-n4RZxpsrlSUD3B/GLVoM2CPckvDkbyaMyg6h4QNbuH0=";
+  vendorHash = "sha256-U2fw/1tnRwmd9qzEcrMduZbbNU67NbDhG2Id5IHj5js=";
 
   meta = {
     description = "TUI monitor configuration tool for Hyprland with visual layout, drag-and-drop, and profile management";
-    homepage = "https://github.com/erans/hyprmon";
+    inherit (finalAttrs.src.meta) homepage;
+    changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ onatustun ];
     mainProgram = "hyprmon";
+    platforms = lib.platforms.linux;
   };
 })
