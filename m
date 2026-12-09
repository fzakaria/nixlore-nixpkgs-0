From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wordpress_7_2: init at 7.2
Date: Wed, 09 Dec 2026 14:10:42 +0000
Message-ID: <599851.patch.6c3038898b2b@nixpkgs.nixlore.dev>
In-Reply-To: <599851@nixpkgs.nixlore.dev>
References: <599851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599851/commits/6c3038898b2b1016193857333bb41fa5705a95a5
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
index ab720acb9006..f08ea0db5d53 100644
--- a/nixos/tests/wordpress.nix
+++ b/nixos/tests/wordpress.nix
@@ -92,6 +92,7 @@ rec {
         "6_9"
         "7_0"
         "7_1"
+        "7_2"
       ];
 
   testScript = ''
diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 05b9a8305c8e..1d57bcc17b8c 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -21,4 +21,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     version = "7.1.5";
     hash = "sha256-BThX2YDq7ocCxhfGhZSL7Lm+JSO6DcvJjk27IwA2fHk=";
   };
+  wordpress_7_2 = {
+    version = "7.2";
+    hash = "sha256-rKz3o6gkVJhj4IFa0Payczr45XSDlX1EFEvxug+o/EA=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff7ad1e88c30..a7c69a9bceaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11558,6 +11558,7 @@ with pkgs;
     wordpress_6_9
     wordpress_7_0
     wordpress_7_1
+    wordpress_7_2
     ;
 
   wordpressPackages = recurseIntoAttrs (
