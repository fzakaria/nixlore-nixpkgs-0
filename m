From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] wordpress_7_1: init at 7.1
Date: Sun, 13 Sep 2026 22:56:34 +0000
Message-ID: <563030.patch.a7e7d1e96619@nixpkgs.nixlore.dev>
In-Reply-To: <563030@nixpkgs.nixlore.dev>
References: <563030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563030/commits/a7e7d1e9661901c6d6af5527dc9044a00f977d95
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/08/mary-lou/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7.1/
Not-cherry-picked-because: not changing default value of WordPress version
---
 nixos/tests/wordpress.nix                   | 1 +
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix             | 1 +
 3 files changed, 6 insertions(+)

diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
index 131b45b01af3..ab720acb9006 100644
--- a/nixos/tests/wordpress.nix
+++ b/nixos/tests/wordpress.nix
@@ -91,6 +91,7 @@ rec {
         "6_8"
         "6_9"
         "7_0"
+        "7_1"
       ];
 
   testScript = ''
diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 6b4566adfb51..981431e34913 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -17,4 +17,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     version = "7.0.4";
     hash = "sha256-Jrmav8ZUJ/urUrJDFVOblE3O8UZ4maUla2wd4sSufkY=";
   };
+  wordpress_7_1 = {
+    version = "7.1";
+    hash = "sha256-BaX4kTj2MrcynxIC8qBVPF9/5Nr45LnKfrrpuUZrnoY=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 772e69d5b3ff..734f37e25050 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11560,6 +11560,7 @@ with pkgs;
     wordpress_6_8
     wordpress_6_9
     wordpress_7_0
+    wordpress_7_1
     ;
 
   wordpressPackages = recurseIntoAttrs (
