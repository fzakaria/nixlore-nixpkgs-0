From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.st: fix build
Date: Tue, 25 Aug 2026 12:43:04 +0000
Message-ID: <556392.patch.c62aad2e6d3d@nixpkgs.nixlore.dev>
In-Reply-To: <556392@nixpkgs.nixlore.dev>
References: <556392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556392/commits/c62aad2e6d3d167cc19f0e03bd124b9dd0e1481a
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/st/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/st/package.nix b/pkgs/by-name/st/st/package.nix
index 60f17a610e82..62e1f960c97f 100644
--- a/pkgs/by-name/st/st/package.nix
+++ b/pkgs/by-name/st/st/package.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString (conf != null) "cp ${finalAttrs.configFile} config.def.h"
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace config.mk --replace "-lrt" ""
+    ''
+    + ''
+      substituteInPlace config.mk \
+        --replace-fail "-lX11 -lutil -lXft" '-lutil `$(PKG_CONFIG) --libs x11 xft`'
     '';
 
   strictDeps = true;
