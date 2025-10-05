From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdrPlugins: fix Nix expression for vdr plugins
Date: Sun, 05 Oct 2025 10:19:49 +0000
Message-ID: <448804.patch.5f49970c5bb5@nixpkgs.nixlore.dev>
In-Reply-To: <448804@nixpkgs.nixlore.dev>
References: <448804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448804/commits/5f49970c5bb5b89d0010a79f85f5c7a23a07736c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d32a640a489b4b4f25ec00d4589f7f216ddcaae6)
---
 pkgs/applications/video/vdr/plugins.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index 05f1b637f101..c86fead10a56 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -38,18 +38,6 @@ in
     buildInputs = oldAttr.buildInputs ++ [ ncurses ];
   });
 
-  inherit
-    (lib.genAttrs [
-      "epgtableid0"
-      "hello"
-      "osddemo"
-      "pictures"
-      "servicedemo"
-      "status"
-      "svdrpdemo"
-    ] mkPlugin)
-    ;
-
   femon = stdenv.mkDerivation rec {
     pname = "vdr-femon";
     version = "2.4.0";
@@ -170,3 +158,12 @@ in
     };
   };
 }
+// (lib.genAttrs [
+  "epgtableid0"
+  "hello"
+  "osddemo"
+  "pictures"
+  "servicedemo"
+  "status"
+  "svdrpdemo"
+] mkPlugin)
