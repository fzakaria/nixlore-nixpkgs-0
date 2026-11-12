From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgmodeler: fix darwin build
Date: Thu, 12 Nov 2026 19:10:52 +0000
Message-ID: <587315.patch.19766eafb4dc@nixpkgs.nixlore.dev>
In-Reply-To: <587315@nixpkgs.nixlore.dev>
References: <587315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587315/commits/19766eafb4dc8fc191299949d9631ddab2ab6249
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pg/pgmodeler/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pg/pgmodeler/package.nix b/pkgs/by-name/pg/pgmodeler/package.nix
index 235e2249727f..f3847b1ecd7e 100644
--- a/pkgs/by-name/pg/pgmodeler/package.nix
+++ b/pkgs/by-name/pg/pgmodeler/package.nix
@@ -36,6 +36,13 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace BuildConfs.cmake \
       --replace-fail 'set(CMAKE_C_COMPILER /usr/bin/clang)' "" \
       --replace-fail 'set(CMAKE_CXX_COMPILER /usr/bin/clang++)' ""
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace DefaultPaths.cmake \
+      --replace-fail 'set(PGSQL_INC /Library/PostgreSQL/17/include)' "" \
+      --replace-fail 'set(PGSQL_LIBS /Library/PostgreSQL/17/lib/libpq.dylib)' "" \
+      --replace-fail 'set(XML2_INC ''${CMAKE_OSX_SYSROOT}/usr/include/libxml2)' "" \
+      --replace-fail 'set(XML2_LIBS ''${CMAKE_OSX_SYSROOT}/usr/lib/libxml2.tbd)' ""
   '';
 
   cmakeFlags = [
