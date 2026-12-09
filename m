From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wordpress_7_2: init at 7.2
Date: Wed, 09 Dec 2026 14:05:02 +0000
Message-ID: <599846.patch.873572916d47@nixpkgs.nixlore.dev>
In-Reply-To: <599846@nixpkgs.nixlore.dev>
References: <599846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599846/commits/873572916d47c21d7d94b983d7260a635a2d7663
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/12/vince/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7.2/
---
 nixos/tests/wordpress.nix                   | 1 +
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix             | 1 +
 3 files changed, 6 insertions(+)

diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
index 83f657deed92..95969452817c 100644
--- a/nixos/tests/wordpress.nix
+++ b/nixos/tests/wordpress.nix
@@ -89,6 +89,7 @@ rec {
       [
         "7_0"
         "7_1"
+        "7_2"
       ];
 
   testScript = ''
diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 17b5affc1c20..936a13f0da4d 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -9,4 +9,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     version = "7.1.5";
     hash = "sha256-BThX2YDq7ocCxhfGhZSL7Lm+JSO6DcvJjk27IwA2fHk=";
   };
+  wordpress_7_2 = {
+    version = "7.2";
+    hash = "sha256-rKz3o6gkVJhj4IFa0Payczr45XSDlX1EFEvxug+o/EA=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a05844dc0373..bae2ce879b63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9748,6 +9748,7 @@ with pkgs;
     wordpress
     wordpress_7_0
     wordpress_7_1
+    wordpress_7_2
     ;
 
   wordpressPackages = recurseIntoAttrs (
