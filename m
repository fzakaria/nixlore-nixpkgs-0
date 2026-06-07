From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpaper: 1.1.29 -> 2.2.8
Date: Sun, 07 Jun 2026 21:34:23 +0000
Message-ID: <529265.patch.a86e904e5a6c@nixpkgs.nixlore.dev>
In-Reply-To: <529265@nixpkgs.nixlore.dev>
References: <529265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529265/commits/a86e904e5a6c23b94a16dda04a016ef7a3acccb8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rrthomas/libpaper/compare/v1.1.29...v2.2.8
---
 pkgs/by-name/li/libpaper/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libpaper/package.nix b/pkgs/by-name/li/libpaper/package.nix
index d15318f30b06..71c6f5326aeb 100644
--- a/pkgs/by-name/li/libpaper/package.nix
+++ b/pkgs/by-name/li/libpaper/package.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.1.29";
+  version = "2.2.8";
   pname = "libpaper";
 
   src = fetchurl {
-    url = "mirror://debian/pool/main/libp/libpaper/libpaper_${finalAttrs.version}.tar.gz";
-    hash = "sha256-JjMOIemjEkZY1RX9hQsM3lRv9C2JsllqUmTF8Wd/BUc=";
+    url = "https://github.com/rrthomas/libpaper/releases/download/v${finalAttrs.version}/libpaper-${finalAttrs.version}.tar.gz";
+    hash = "sha256-HjMFcWkBkYdOykFex2iJ3RG6uYh6IwLWo2Zc0IHE13s=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -36,9 +36,15 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    changelog = "https://github.com/rrthomas/libpaper/releases/tag/v${finalAttrs.version}";
     description = "Library for handling paper characteristics";
-    homepage = "http://packages.debian.org/unstable/source/libpaper";
-    license = lib.licenses.gpl2;
+    homepage = "https://github.com/rrthomas/libpaper";
+    license = with lib.licenses; [
+      gpl2Only
+      gpl3Plus
+      mit
+      publicDomain
+    ];
     platforms = lib.platforms.unix;
   };
 })
