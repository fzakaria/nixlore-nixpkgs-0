From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] man-db: disable tests on darwin
Date: Thu, 08 Oct 2026 18:10:24 +0000
Message-ID: <571813.patch.1ddaaca45833@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/1ddaaca45833847a25e0344387b31953c9ae7570
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very tired on having to restart it many times on every rebuild.
We don't seem to have energy to really fix it,
and it's surely not worth blocking everything on man tests.
---
 pkgs/by-name/ma/man-db/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index 0277e5e7e043..45469fe2882f 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -128,8 +128,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  doCheck =
-    !stdenv.hostPlatform.isMusl # iconv binary
+  doCheck = with stdenv.hostPlatform;
+    !isMusl # iconv binary
+    && !isDarwin
   ;
 
   passthru = {
