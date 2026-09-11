From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mph-2b-damase: mark unfree due to no license
Date: Fri, 11 Sep 2026 05:18:19 +0000
Message-ID: <562147.patch.13eed868a44f@nixpkgs.nixlore.dev>
In-Reply-To: <562147@nixpkgs.nixlore.dev>
References: <562147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562147/commits/13eed868a44f9262e7aea3b21eec9978cfcc8fe8
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mph_2b_damase/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mph_2b_damase/package.nix b/pkgs/by-name/mp/mph_2b_damase/package.nix
index 07601746979a..66211ab719da 100644
--- a/pkgs/by-name/mp/mph_2b_damase/package.nix
+++ b/pkgs/by-name/mp/mph_2b_damase/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenvNoCC,
   fetchzip,
   installFonts,
@@ -15,5 +16,9 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [ installFonts ];
 
-  meta = { };
+  meta = {
+    # Some other repositories list it as Public Domain; couldn't find evidence for this
+    license = lib.licenses.unfree;
+    homepage = "https://www.wazu.jp/gallery/views/View_MPH2BDamase.html";
+  };
 }
