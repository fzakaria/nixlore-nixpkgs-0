From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprpaper: enable version check
Date: Fri, 30 Jan 2026 16:15:41 +0000
Message-ID: <485388.patch.7563af48e83c@nixpkgs.nixlore.dev>
In-Reply-To: <485388@nixpkgs.nixlore.dev>
References: <485388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485388/commits/7563af48e83ca28f5ee88e14cc23a927bd3cc4bf
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpaper/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/hy/hyprpaper/package.nix b/pkgs/by-name/hy/hyprpaper/package.nix
index 4d858ca753da..63c80826c05b 100644
--- a/pkgs/by-name/hy/hyprpaper/package.nix
+++ b/pkgs/by-name/hy/hyprpaper/package.nix
@@ -32,6 +32,7 @@
   wayland,
   wayland-protocols,
   util-linux,
+  versionCheckHook,
 }:
 
 gcc15Stdenv.mkDerivation (finalAttrs: {
@@ -86,6 +87,9 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     util-linux
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     inherit (finalAttrs.src.meta) homepage;
     description = "Blazing fast wayland wallpaper utility";
