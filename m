From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuned: patch profile scripts
Date: Fri, 29 Aug 2025 00:52:00 +0000
Message-ID: <438077.patch.efe1fea3cd9e@nixpkgs.nixlore.dev>
In-Reply-To: <438077@nixpkgs.nixlore.dev>
References: <438077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438077/commits/efe1fea3cd9eb9d47f22542a00423b939e25c148
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuned/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tu/tuned/package.nix b/pkgs/by-name/tu/tuned/package.nix
index d58ab8cbf71c..4a994a43c0f9 100644
--- a/pkgs/by-name/tu/tuned/package.nix
+++ b/pkgs/by-name/tu/tuned/package.nix
@@ -48,16 +48,19 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs .
 
     substituteInPlace tuned-gui.py tuned.service tuned/ppd/tuned-ppd.service \
-      --replace-warn "/usr/sbin/" "$out/bin/"
-
-    substituteInPlace tuned-gui.py \
-      --replace-warn "/usr/share/" "$out/share/"
+      --replace-fail "/usr/sbin/" "$out/bin/"
 
     substituteInPlace tuned-gui.desktop \
-      --replace-warn "/usr/sbin/tuned-gui" "tuned-gui"
+      --replace-fail "/usr/sbin/tuned-gui" "tuned-gui"
 
     substituteInPlace experiments/powertop2tuned.py \
-      --replace-warn "/usr/sbin/powertop" "${lib.getExe powertop}"
+      --replace-fail "/usr/sbin/powertop" "${lib.getExe powertop}"
+
+    substituteInPlace \
+      tuned/{gtk/tuned_dialog.py,consts.py} tuned-gui.py tuned-adm.bash \
+      $(find profiles/ -type f -executable -name '*.sh') \
+      --replace-warn "/usr/share" "$out/share" \
+      --replace-warn "/usr/lib" "$out/lib"
   '';
 
   strictDeps = true;
