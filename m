From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/fontconfig-default-fonts: switch to containers, don't use cantarell-fonts
Date: Fri, 26 Jun 2026 13:41:16 +0000
Message-ID: <535675.patch.d17c9cc948f2@nixpkgs.nixlore.dev>
In-Reply-To: <535675@nixpkgs.nixlore.dev>
References: <535675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535675/commits/d17c9cc948f2a6b8f226c482ef4cc3ecf0a96bc8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fontconfig-default-fonts.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/fontconfig-default-fonts.nix b/nixos/tests/fontconfig-default-fonts.nix
index 4a46b3e17172..9e6becd5ed02 100644
--- a/nixos/tests/fontconfig-default-fonts.nix
+++ b/nixos/tests/fontconfig-default-fonts.nix
@@ -6,20 +6,19 @@
     jtojnar
   ];
 
-  nodes.machine =
+  containers.machine =
     { config, pkgs, ... }:
     {
       fonts.enableDefaultPackages = true; # Background fonts
       fonts.packages = with pkgs; [
         noto-fonts-color-emoji
-        cantarell-fonts
         twitter-color-emoji
         source-code-pro
         gentium
       ];
       fonts.fontconfig.defaultFonts = {
         serif = [ "Gentium" ];
-        sansSerif = [ "Cantarell" ];
+        sansSerif = [ "DejaVu Sans" ];
         monospace = [ "Source Code Pro" ];
         emoji = [ "Twitter Color Emoji" ];
       };
@@ -27,7 +26,7 @@
 
   testScript = ''
     machine.succeed("fc-match serif | grep '\"Gentium\"'")
-    machine.succeed("fc-match sans-serif | grep '\"Cantarell\"'")
+    machine.succeed("fc-match sans-serif | grep '\"DejaVu Sans\"'")
     machine.succeed("fc-match monospace | grep '\"Source Code Pro\"'")
     machine.succeed("fc-match emoji | grep '\"Twitter Color Emoji\"'")
   '';
