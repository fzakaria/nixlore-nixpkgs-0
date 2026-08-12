From: "Gcommer" <gcommer+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awesome: support programs.gdk-pixbuf.modulePackages customization
Date: Wed, 12 Aug 2026 18:24:35 +0000
Message-ID: <551989.patch.806dd9a73e2e@nixpkgs.nixlore.dev>
In-Reply-To: <551989@nixpkgs.nixlore.dev>
References: <551989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551989/commits/806dd9a73e2ede1a17590c85dadea3a1850a3fbb
X-GitHub-Login: Gcommer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `programs.gdk-pixbuf.modulePackages` does not affect awesome, because it changes `environment.sessionVariables` but awesome's wrapper overrides those changes back to the build input values of `GDK_PIXBUF_MODULE_FILE`.

Tested with: `programs.gdk-pixbuf.modulePackages = [ pkgs.webp-pixbuf-loader ];`
Without this fix, that does not allow awesome to render webp images. With this fix, they render correctly.
---
 pkgs/by-name/aw/awesome/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awesome/package.nix b/pkgs/by-name/aw/awesome/package.nix
index ee838e6c236e..46b6d5a495a9 100644
--- a/pkgs/by-name/aw/awesome/package.nix
+++ b/pkgs/by-name/aw/awesome/package.nix
@@ -164,7 +164,7 @@ stdenv.mkDerivation rec {
     # arguments every restart
     mv "$out/bin/awesome" "$out/bin/.awesome-wrapped"
     makeWrapper "$out/bin/.awesome-wrapped" "$out/bin/awesome" \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
+      --set-default GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
       --add-flags '--search ${luaEnv}/lib/lua/${lua.luaversion}' \
       --add-flags '--search ${luaEnv}/share/lua/${lua.luaversion}' \
       --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
