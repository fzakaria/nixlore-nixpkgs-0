From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] adapta-gtk-theme: fix and try to clarify licensing
Date: Sun, 02 Aug 2026 22:00:26 +0000
Message-ID: <548594.patch.c6d9db2496bb@nixpkgs.nixlore.dev>
In-Reply-To: <548594@nixpkgs.nixlore.dev>
References: <548594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548594/commits/c6d9db2496bb338af9020a050bbcfbe1e9cb9a12
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license bump from cc-by-sa-30 to cc-by-sa-40 in [3.89.3.1] appears
to have slipped through e0d18259939f1fe1a25b08b4922c3f798df53aa5.

[3.89.3.1]: https://github.com/adapta-project/adapta-gtk-theme/releases/tag/3.89.3.1
---
 pkgs/by-name/ad/adapta-gtk-theme/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
index 8c5ce9e2ed07..deddea76d137 100644
--- a/pkgs/by-name/ad/adapta-gtk-theme/package.nix
+++ b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
@@ -60,10 +60,18 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Adaptive GTK theme based on Material Design Guidelines";
     homepage = "https://github.com/adapta-project/adapta-gtk-theme";
-    license = with lib.licenses; [
-      gpl2
-      cc-by-sa-30
-    ];
+    license =
+      with lib.licenses;
+      # cc-by-sa-40 (svg files) is technically incompatible with gpl2 (everything else),
+      # but cc-by-sa-40 is compatible with gpl3, which this project used to be licensed
+      # under at some point. The intent behind this exact license combination is effectively
+      # lost to time, as more than 700 issues have been made inaccessible even prior to the
+      # repository's archival. At the very least we know it's not `OR [ gpl2 cc-by-sa-40 ]`
+      # based on the README.md and the svg sources (which say cc-by-sa-40 in their xml).
+      AND [
+        gpl2
+        cc-by-sa-40
+      ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       romildo
