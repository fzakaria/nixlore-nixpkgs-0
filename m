From: "kewiechecki" <kewiechecki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] st: fix build when config.st.conf is set
Date: Wed, 07 Oct 2026 11:44:05 +0000
Message-ID: <571283.patch.e9b620140b42@nixpkgs.nixlore.dev>
In-Reply-To: <571283@nixpkgs.nixlore.dev>
References: <571283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571283/commits/e9b620140b42b8ea2f04bf8d1925487ab8e5356a
X-GitHub-Login: kewiechecki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/st/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/st/package.nix b/pkgs/by-name/st/st/package.nix
index 62e1f960c97f..9f6022bde663 100644
--- a/pkgs/by-name/st/st/package.nix
+++ b/pkgs/by-name/st/st/package.nix
@@ -37,7 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
   configFile = lib.optionalString (conf != null) (writeText "config.def.h" conf);
 
   postPatch =
-    lib.optionalString (conf != null) "cp ${finalAttrs.configFile} config.def.h"
+    lib.optionalString (conf != null) ''
+      cp ${finalAttrs.configFile} config.def.h
+    ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace config.mk --replace "-lrt" ""
     ''
