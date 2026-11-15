From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.rustaceanvim: unbreak on darwin
Date: Sun, 15 Nov 2026 14:30:18 +0000
Message-ID: <588611.patch.7f4ef356235d@nixpkgs.nixlore.dev>
In-Reply-To: <588611@nixpkgs.nixlore.dev>
References: <588611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588611/commits/7f4ef356235de505066ed8af1f54ae8bd4917e2d
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index c3a5d37ade6c..b7b5875aeb92 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -1186,11 +1186,14 @@ in
     ];
   };
 
-  rustaceanvim = prev.rustaceanvim.overrideAttrs (old: {
-    postPatch = (old.postPatch or "") + ''
-      substituteInPlace spec/integration/lsp_spec.lua \
-        --replace-fail '#[cfg(target_os = "linux")]' '#[cfg(any(target_os = "linux", target_os = "macos"))]'
-    '';
+  rustaceanvim = prev.rustaceanvim.overrideAttrs {
+    patches = [
+      (fetchpatch {
+        name = "rustaceanvim-macos-tests.patch";
+        url = "https://github.com/mrcjkb/rustaceanvim/commit/1d19d8112db57f376e70b24780fb7d15612f4669.patch";
+        hash = "sha256-7Gw4QgVBm7dIMiznGDejQ+aNq+DQEdsxkJ35T5A/EN4=";
+      })
+    ];
     doCheck = lua.luaversion == "5.1";
     nativeCheckInputs = [
       final.nlua
@@ -1204,7 +1207,7 @@ in
     preCheck = ''
       LUA_PATH="${vimPlugins.nvim-dap}/lua/?.lua;${vimPlugins.nvim-dap}/lua/?/init.lua;$LUA_PATH"
     '';
-  });
+  };
 
   sofa = prev.sofa.overrideAttrs (old: {
     nativeBuildInputs = old.nativeBuildInputs ++ [
