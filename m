From: "emily-lavender" <emily@foggy.city>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fennel-ls: switch from luaPackages.fennel to fennel
Date: Fri, 09 Oct 2026 07:37:19 +0000
Message-ID: <572037.patch.da0c09db9fe8@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037/commits/da0c09db9fe8f1198602e724c001382f056ca5c8
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fennel-ls/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fe/fennel-ls/package.nix b/pkgs/by-name/fe/fennel-ls/package.nix
index 39b889c99d9f..e275667d5fc5 100644
--- a/pkgs/by-name/fe/fennel-ls/package.nix
+++ b/pkgs/by-name/fe/fennel-ls/package.nix
@@ -2,14 +2,9 @@
   lib,
   stdenv,
   fetchFromSourcehut,
-  lua5_5,
+  fennel,
   pandoc,
 }:
-
-let
-  lua = lua5_5;
-  luaPackages = lua.pkgs;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fennel-ls";
   version = "0.2.4";
@@ -21,8 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RIkwL/nF0LwQZOXlUidyQVfRWuFBO5TobNTZrUFuJ64=";
   };
   buildInputs = [
-    lua
-    luaPackages.fennel
+    fennel
   ];
   nativeBuildInputs = [ pandoc ];
   makeFlags = [ "PREFIX=$(out)" ];
@@ -37,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
       luftmensch-luftmensch
       yisraeldov
     ];
-    inherit (lua.meta) platforms;
+    inherit (fennel.meta) platforms;
     mainProgram = "fennel-ls";
   };
 })
