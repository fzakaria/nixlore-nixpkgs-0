From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wordpress_7_2: init at 7.2
Date: Wed, 09 Dec 2026 14:07:52 +0000
Message-ID: <599850.patch.bebfbf8094e5@nixpkgs.nixlore.dev>
In-Reply-To: <599850@nixpkgs.nixlore.dev>
References: <599850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599850/commits/bebfbf8094e5d95e10a24bae2486faffe6f7a500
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
index b0a7e69e8608..4fb77879c84c 100644
--- a/nixos/tests/wordpress.nix
+++ b/nixos/tests/wordpress.nix
@@ -90,6 +90,7 @@ rec {
         "6_9"
         "7_0"
         "7_1"
+        "7_2"
       ];
 
   testScript = ''
diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 8a834d1b7c21..dfcbf9dfc3a6 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -13,4 +13,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     version = "7.1.5";
     hash = "sha256-BThX2YDq7ocCxhfGhZSL7Lm+JSO6DcvJjk27IwA2fHk=";
   };
+  wordpress_7_2 = {
+    version = "7.2";
+    hash = "sha256-rKz3o6gkVJhj4IFa0Payczr45XSDlX1EFEvxug+o/EA=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3be4677a249..387e3a36990b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9785,6 +9785,7 @@ with pkgs;
     wordpress_6_9
     wordpress_7_0
     wordpress_7_1
+    wordpress_7_2
     ;
 
   wordpressPackages = recurseIntoAttrs (
