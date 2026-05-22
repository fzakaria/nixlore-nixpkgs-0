From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wordpress: 6.9.4 -> 7.0
Date: Fri, 22 May 2026 19:22:30 +0000
Message-ID: <523127.patch.ee40a45bbb49@nixpkgs.nixlore.dev>
In-Reply-To: <523127@nixpkgs.nixlore.dev>
References: <523127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523127/commits/ee40a45bbb49541f22be08541e8d04fedf358acb
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wordpress.nix                   | 1 +
 pkgs/servers/web-apps/wordpress/default.nix | 6 +++++-
 pkgs/top-level/all-packages.nix             | 1 +
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
index edf59fa23368..131b45b01af3 100644
--- a/nixos/tests/wordpress.nix
+++ b/nixos/tests/wordpress.nix
@@ -90,6 +90,7 @@ rec {
         "6_7"
         "6_8"
         "6_9"
+        "7_0"
       ];
 
   testScript = ''
diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 7c75e9b90816..5d80fbb90d73 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
-  wordpress = wordpress_6_9;
+  wordpress = wordpress_7_0;
   wordpress_6_7 = {
     version = "6.7.5";
     hash = "sha256-IS9B6kwjWLYLybmWG2Ym5+JAgFExMqhcEQsJJF2puXg=";
@@ -13,4 +13,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     version = "6.9.4";
     hash = "sha256-22EK2fVJ4Ku1rz49XGcpxY2HRDllTN8K/qQlsuqJXzU=";
   };
+  wordpress_7_0 = {
+    version = "7.0";
+    hash = "sha256-UwyP3rFvsK/9tT63J7agS7jRZmIcIAKeOJyrsBoPqSE=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd02ed8d386e..ef8f1bb07a01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11767,6 +11767,7 @@ with pkgs;
     wordpress_6_7
     wordpress_6_8
     wordpress_6_9
+    wordpress_7_0
     ;
 
   wordpressPackages = recurseIntoAttrs (
