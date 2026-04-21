From: "Jo" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] zvbi: make use of compound licenses and cleanup
Date: Tue, 21 Apr 2026 11:03:01 +0000
Message-ID: <512053.patch.ccf16a792a5e@nixpkgs.nixlore.dev>
In-Reply-To: <512053@nixpkgs.nixlore.dev>
References: <512053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512053/commits/ccf16a792a5ed2aa77d6b10be6f06228bd6b170d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zv/zvbi/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index 8307fdba361d..50c58744efab 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -66,15 +66,20 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/zapping-vbi/zvbi";
     changelog = "https://github.com/zapping-vbi/zvbi/blob/${finalAttrs.src.rev}/ChangeLog";
     pkgConfigModules = [ "zvbi-0.2" ];
-    license = with lib.licenses; [
-      bsd2
-      bsd3
-      gpl2
-      gpl2Plus
-      lgpl21Plus
-      lgpl2Plus
-      mit
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        (OR [
+          bsd3
+          gpl2Plus
+        ])
+        gpl2Only
+        gpl2Plus
+        lgpl21Plus
+        lgpl2Plus
+        mit
+      ];
     maintainers = with lib.maintainers; [ jopejoe1 ];
   };
 })
