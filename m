From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpvqt: add darwin platforms to supported platforms
Date: Wed, 26 Nov 2025 19:34:56 +0000
Message-ID: <465340.patch.9a57ae0476e5@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340/commits/9a57ae0476e51a2b1edc2e03e26a59f151754812
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mio <mio@mio19.uk>
---
 pkgs/kde/misc/mpvqt/default.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/kde/misc/mpvqt/default.nix b/pkgs/kde/misc/mpvqt/default.nix
index c70e01e0c0cf..2ee908b3bbbe 100644
--- a/pkgs/kde/misc/mpvqt/default.nix
+++ b/pkgs/kde/misc/mpvqt/default.nix
@@ -25,14 +25,22 @@ mkKdeDerivation rec {
 
   extraCmakeFlags = [ "-DQt6_DIR=${qtbase}/lib/cmake/Qt6" ];
 
-  meta.license = with lib.licenses; [
-    bsd2
-    bsd3
-    cc-by-sa-40
-    cc0
-    lgpl21Only
-    lgpl3Only
-    lgpl3Plus
-    mit
-  ];
+  meta = {
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    license = with lib.licenses; [
+      bsd2
+      bsd3
+      cc-by-sa-40
+      cc0
+      lgpl21Only
+      lgpl3Only
+      lgpl3Plus
+      mit
+    ];
+  };
 }
