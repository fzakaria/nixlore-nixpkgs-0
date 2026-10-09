From: "emily-lavender" <emily@foggy.city>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fnlfmt: switch from luaPackages.fennel to fennel
Date: Fri, 09 Oct 2026 07:37:20 +0000
Message-ID: <572037.patch.76d884422ce3@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037/commits/76d884422ce362f3ef18a5fc2d85d9d2083e3071
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fnlfmt/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fn/fnlfmt/package.nix b/pkgs/by-name/fn/fnlfmt/package.nix
index ae105f5136e9..0282560cb00a 100644
--- a/pkgs/by-name/fn/fnlfmt/package.nix
+++ b/pkgs/by-name/fn/fnlfmt/package.nix
@@ -2,14 +2,9 @@
   lib,
   stdenv,
   fetchFromSourcehut,
-  lua5_5,
+  fennel,
 }:
 
-let
-  lua = lua5_5;
-  luaPackages = lua.luaOnBuild.pkgs;
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "fnlfmt";
   version = "0.3.2";
@@ -21,13 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wbeWAv4xhxh7M6tRd9qpgBRtg1/fqg0AUPvh2M5f60Q=";
   };
 
-  nativeBuildInputs = [ luaPackages.fennel ];
-
-  buildInputs = [ lua ];
+  buildInputs = [ fennel ];
 
   makeFlags = [
     "PREFIX=$(out)"
-    "FENNEL=${luaPackages.fennel}/bin/fennel"
+    "FENNEL=${fennel}/bin/fennel"
   ];
 
   doInstallCheck = true;
@@ -44,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = finalAttrs.src.meta.homepage;
     changelog = "${finalAttrs.src.meta.homepage}/tree/${finalAttrs.version}/changelog.md";
     license = lib.licenses.mit;
-    platforms = lua.meta.platforms;
+    platforms = fennel.meta.platforms;
     maintainers = with lib.maintainers; [ chiroptical ];
     mainProgram = "fnlfmt";
   };
