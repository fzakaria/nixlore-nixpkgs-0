From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] urserver: remove 'with lib'
Date: Mon, 18 Aug 2025 09:47:43 +0000
Message-ID: <434689.patch.5a33968645f9@nixpkgs.nixlore.dev>
In-Reply-To: <434689@nixpkgs.nixlore.dev>
References: <434689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434689/commits/5a33968645f9502dd02490aad3397b9d34154ded
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urserver/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ur/urserver/package.nix b/pkgs/by-name/ur/urserver/package.nix
index 2788afed5cef..b3f9261060be 100644
--- a/pkgs/by-name/ur/urserver/package.nix
+++ b/pkgs/by-name/ur/urserver/package.nix
@@ -38,12 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r manager $out/bin/manager
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.unifiedremote.com/";
     description = "One-and-only remote for your computer";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ sfrijters ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ sfrijters ];
     platforms = [ "x86_64-linux" ];
   };
 })
