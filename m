From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nam-shub-of-enki: move emacs into main drv
Date: Mon, 30 Nov 2026 10:49:24 +0000
Message-ID: <595508.patch.3cad9f5f2445@nixpkgs.nixlore.dev>
In-Reply-To: <595508@nixpkgs.nixlore.dev>
References: <595508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595508/commits/3cad9f5f244579faf06b5321777dc3d521a4845e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 948384ab3c182efcf1c9117710c0559c783f3d27)
---
 pkgs/by-name/na/nam-shub-of-enki/package.nix | 30 +++++++++-----------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/na/nam-shub-of-enki/package.nix b/pkgs/by-name/na/nam-shub-of-enki/package.nix
index 7e8f27523b94..819af3254b7b 100644
--- a/pkgs/by-name/na/nam-shub-of-enki/package.nix
+++ b/pkgs/by-name/na/nam-shub-of-enki/package.nix
@@ -44,22 +44,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cargoHash = "sha256-Askh1l/tt32JoWuwjE3vKy1/5q20v/5B/PlPQTTX2pA=";
   };
 
-  nativeBuildInputs =
-    let
-      emacs' = (emacsPackagesFor emacs).emacsWithPackages (
-        epkgs:
-        (with epkgs; [
-          org-roam
-          ox-hugo
-          projectile
-        ])
-      );
-    in
-    [
-      just
-      emacs'
-      finalAttrs.pgpgpg
-    ];
+  emacs = (emacsPackagesFor emacs).emacsWithPackages (
+    epkgs:
+    (with epkgs; [
+      org-roam
+      ox-hugo
+      projectile
+    ])
+  );
+
+  nativeBuildInputs = [
+    just
+    finalAttrs.emacs
+    finalAttrs.pgpgpg
+  ];
 
   nativeCheckInputs = [ iocaine ];
 
