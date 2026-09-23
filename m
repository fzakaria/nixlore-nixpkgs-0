From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixosTests.lomiri: Add newer settings for wallpaper
Date: Wed, 23 Sep 2026 13:37:59 +0000
Message-ID: <566204.patch.85b3b4d26304@nixpkgs.nixlore.dev>
In-Reply-To: <566204@nixpkgs.nixlore.dev>
References: <566204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566204/commits/85b3b4d263045f617cb9b4d5181b1c40ef569012
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work perfectly, but oh well...
---
 nixos/tests/lomiri.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index f759f06928b6..43c869bb102c 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -80,6 +80,13 @@ let
 
   lomiriWallpaperDconfSettings = pkgs: {
     settings = {
+      "com/lomiri/shell" = {
+        background-picture-uri = "file://${wallpaperFile pkgs}";
+      };
+      "com/lomiri/shell/greeter" = {
+        background-picture-uri = "file://${wallpaperFile pkgs}";
+      };
+      # Fallback
       "org/gnome/desktop/background" = {
         picture-uri = "file://${wallpaperFile pkgs}";
       };
