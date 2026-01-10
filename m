From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] treewide: rename all references to xorg.xfs to xfs
Date: Sat, 10 Jan 2026 21:51:36 +0000
Message-ID: <478832.patch.0110dcc627e5@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/0110dcc627e58e00688f9ae181ede5f03817e320
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 nixos/modules/services/x11/xfs.nix  | 2 +-
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/xfs.nix b/nixos/modules/services/x11/xfs.nix
index 9214f176c10b..022f6a3cbef2 100644
--- a/nixos/modules/services/x11/xfs.nix
+++ b/nixos/modules/services/x11/xfs.nix
@@ -43,7 +43,7 @@ in
       description = "X Font Server";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.xorg.xfs ];
+      path = [ pkgs.xfs ];
       script = "xfs -config ${configFile}";
     };
   };
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index b2ce8a7080ff..556cf1229ec5 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xfs,
   xeyes,
   xev,
   xdriinfo,
@@ -159,7 +160,7 @@ let
     xdriinfo
     xev
     xeyes
-    xorg.xfs
+    xfs
     xorg.xgamma
     xorg.xhost
     xorg.xinput
