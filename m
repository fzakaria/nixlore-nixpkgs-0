From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvrocks: do not use cmakeFlagsArray
Date: Wed, 18 Nov 2026 20:02:55 +0000
Message-ID: <590051.patch.65b3774e243a@nixpkgs.nixlore.dev>
In-Reply-To: <590051@nixpkgs.nixlore.dev>
References: <590051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590051/commits/65b3774e243a23574cb7483955a70c363ca684b7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs we can and should use cmakeFlags directly
---
 pkgs/by-name/kv/kvrocks/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kv/kvrocks/package.nix b/pkgs/by-name/kv/kvrocks/package.nix
index f7e4ef29010d..eebcb4bdd65c 100644
--- a/pkgs/by-name/kv/kvrocks/package.nix
+++ b/pkgs/by-name/kv/kvrocks/package.nix
@@ -313,7 +313,7 @@ stdenv.mkDerivation (finalAttrs: {
     # LuaJIT defaults to gcc, which may be unavailable (e.g. Darwin stdenv).
     substituteInPlace $TMPDIR/luajit/src/Makefile \
       --replace-fail "DEFAULT_CC = gcc" "DEFAULT_CC = $CC"
-    cmakeFlagsArray+=("-DFETCHCONTENT_SOURCE_DIR_LUAJIT=$TMPDIR/luajit")
+    cmakeFlags+=("-DFETCHCONTENT_SOURCE_DIR_LUAJIT=$TMPDIR/luajit")
   '';
 
   cmakeFlags = [
