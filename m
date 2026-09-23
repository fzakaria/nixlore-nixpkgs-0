From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hdfview: actually install desktop file
Date: Wed, 23 Sep 2026 12:20:35 +0000
Message-ID: <566170.patch.1edf3aab8368@nixpkgs.nixlore.dev>
In-Reply-To: <566170@nixpkgs.nixlore.dev>
References: <566170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566170/commits/1edf3aab836816a4b585c9832ad762511a422372
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdfview/package.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/hd/hdfview/package.nix b/pkgs/by-name/hd/hdfview/package.nix
index 987d3ba3a6ac..34476644aa30 100644
--- a/pkgs/by-name/hd/hdfview/package.nix
+++ b/pkgs/by-name/hd/hdfview/package.nix
@@ -57,17 +57,19 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postBuild
     '';
 
-  desktopItem = makeDesktopItem rec {
-    name = "HDFView";
-    desktopName = name;
-    exec = name;
-    icon = name;
-    comment = finalAttrs.finalPackage.meta.description;
-    categories = [
-      "Science"
-      "DataVisualization"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem rec {
+      name = "HDFView";
+      desktopName = name;
+      exec = name;
+      icon = name;
+      comment = finalAttrs.finalPackage.meta.description;
+      categories = [
+        "Science"
+        "DataVisualization"
+      ];
+    })
+  ];
 
   installPhase = ''
     runHook preInstall
