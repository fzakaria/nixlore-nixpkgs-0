From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nam-shub-of-enki: move emacs into main drv
Date: Sat, 28 Nov 2026 19:07:12 +0000
Message-ID: <594673.patch.948384ab3c18@nixpkgs.nixlore.dev>
In-Reply-To: <594673@nixpkgs.nixlore.dev>
References: <594673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594673/commits/948384ab3c182efcf1c9117710c0559c783f3d27
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
