From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wordpress: 7.0.4 -> 7.1
Date: Thu, 20 Aug 2026 13:32:32 +0000
Message-ID: <554703.patch.61fad0ed748d@nixpkgs.nixlore.dev>
In-Reply-To: <554703@nixpkgs.nixlore.dev>
References: <554703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554703/commits/61fad0ed748d4d7226423374d6ca084b923a1156
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/08/mary-lou/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7.1/
---
 nixos/tests/wordpress.nix                   | 1 +
 pkgs/servers/web-apps/wordpress/default.nix | 6 +++++-
 pkgs/top-level/all-packages.nix             | 1 +
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
index 4ecc5c2b21b6..b0a7e69e8608 100644
--- a/nixos/tests/wordpress.nix
+++ b/nixos/tests/wordpress.nix
@@ -89,6 +89,7 @@ rec {
       [
         "6_9"
         "7_0"
+        "7_1"
       ];
 
   testScript = ''
diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index dd5a80a7cb8b..397a823e5f57 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
-  wordpress = wordpress_7_0;
+  wordpress = wordpress_7_1;
   wordpress_6_9 = {
     version = "6.9.7";
     hash = "sha256-Ef1l7Mv03V3l7LNyS1X5LFbWweqWdJf+k3S83XpvvaY=";
@@ -9,4 +9,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     version = "7.0.4";
     hash = "sha256-Jrmav8ZUJ/urUrJDFVOblE3O8UZ4maUla2wd4sSufkY=";
   };
+  wordpress_7_1 = {
+    version = "7.1";
+    hash = "sha256-BaX4kTj2MrcynxIC8qBVPF9/5Nr45LnKfrrpuUZrnoY=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86b784d720d4..f8bb8250e9c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10749,6 +10749,7 @@ with pkgs;
     wordpress
     wordpress_6_9
     wordpress_7_0
+    wordpress_7_1
     ;
 
   wordpressPackages = recurseIntoAttrs (
