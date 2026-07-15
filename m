From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wordpress_7_0: init at 7.0
Date: Wed, 15 Jul 2026 20:53:54 +0000
Message-ID: <542360.patch.ea14c61e2b1c@nixpkgs.nixlore.dev>
In-Reply-To: <542360@nixpkgs.nixlore.dev>
References: <542360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542360/commits/ea14c61e2b1c36722ac66a9d5d471e22c2f44238
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wordpress.nix                   | 1 +
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix             | 1 +
 3 files changed, 6 insertions(+)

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
index 7c75e9b90816..5074569acb15 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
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
index ad80a543d4be..292e97c7914d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11514,6 +11514,7 @@ with pkgs;
     wordpress_6_7
     wordpress_6_8
     wordpress_6_9
+    wordpress_7_0
     ;
 
   wordpressPackages = recurseIntoAttrs (
