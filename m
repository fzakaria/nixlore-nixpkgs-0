From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cl-launch: make use of compound licenses
Date: Fri, 15 May 2026 11:50:42 +0000
Message-ID: <520411.patch.92ab499a4f31@nixpkgs.nixlore.dev>
In-Reply-To: <520411@nixpkgs.nixlore.dev>
References: <520411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520411/commits/92ab499a4f315db75a21df1c26028f1edb233d40
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cl-launch/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cl-launch/package.nix b/pkgs/by-name/cl/cl-launch/package.nix
index 5b8e9eabb12f..122cd5fe9479 100644
--- a/pkgs/by-name/cl/cl-launch/package.nix
+++ b/pkgs/by-name/cl/cl-launch/package.nix
@@ -26,7 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Common Lisp launcher script";
-    license = lib.licenses.llgpl21;
+    license =
+      with lib.licenses;
+      OR [
+        (WITH lgpl21Only llgplPreamble)
+        bugroff
+      ];
     maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.unix;
   };
