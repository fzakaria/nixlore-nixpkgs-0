From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sudo: add bsdAskToEndorse to license and use compound license
Date: Fri, 21 Aug 2026 11:33:09 +0000
Message-ID: <555029.patch.682b8ddf36ea@nixpkgs.nixlore.dev>
In-Reply-To: <555029@nixpkgs.nixlore.dev>
References: <555029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555029/commits/682b8ddf36eafe69f200de7d6b4e27a2ec5380f1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sudo/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/su/sudo/package.nix b/pkgs/by-name/su/sudo/package.nix
index 781761698db3..0bf75a502dbb 100644
--- a/pkgs/by-name/su/sudo/package.nix
+++ b/pkgs/by-name/su/sudo/package.nix
@@ -106,12 +106,15 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://www.sudo.ws/";
     # From https://www.sudo.ws/about/license/
-    license = with lib.licenses; [
-      sudo
-      bsd2
-      bsd3
-      zlib
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        sudo
+        bsdAskToEndorse
+        bsd2
+        bsd3
+        zlib
+      ];
     maintainers = with lib.maintainers; [ rhendric ];
     platforms = lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.openbsd;
     mainProgram = "sudo";
