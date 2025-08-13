From: "Matt" <mattdef@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update pkgs/by-name/ru/rustrland/package.nix
Date: Wed, 13 Aug 2025 22:17:35 +0000
Message-ID: <433510.patch.f8324ad41b4e@nixpkgs.nixlore.dev>
In-Reply-To: <433510@nixpkgs.nixlore.dev>
References: <433510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433510/commits/f8324ad41b4e718531a81589c90b3d46a0b8252f
X-GitHub-Login: mattdef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/ru/rustrland/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ru/rustrland/package.nix b/pkgs/by-name/ru/rustrland/package.nix
index a970d7426f96..d272a975dba9 100644
--- a/pkgs/by-name/ru/rustrland/package.nix
+++ b/pkgs/by-name/ru/rustrland/package.nix
@@ -29,11 +29,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [ "--bins" ];
   cargoTestFlags = [ "--bins" ];
 
-  meta = with pkgs.lib; {
-    description = "A Rust-powered window management for Hyprland - Fast, reliable plugin system";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rust-powered window management for Hyprland";
     homepage = "https://github.com/mattdef/rustrland";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ]; # FIXME: Add yourself as a maintainers
+    mainProgram = "rustrland";
   };
 })
