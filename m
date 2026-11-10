From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] luaPackages.rustaceanvim: 9.2.1-2 -> 9.2.2-2
Date: Tue, 10 Nov 2026 21:12:36 +0000
Message-ID: <586407.patch.e563705deeca@nixpkgs.nixlore.dev>
In-Reply-To: <586407@nixpkgs.nixlore.dev>
References: <586407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586407/commits/e563705deecafa53f7466abfeef91eececa77d34
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lua-modules/generated-packages.nix         | 12 ++++++------
 pkgs/development/lua-modules/overrides.nix     | 18 ++++++++++++++++--
 2 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 475f8bfb1a57..eedc9259df62 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -5974,21 +5974,21 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "rustaceanvim";
-      version = "9.2.1-2";
+      version = "9.2.2-2";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/rustaceanvim-9.2.1-2.rockspec";
-          sha256 = "10icfi38z1qx9ma7ixj3j3cbkfsfhnbw3zhwjab6p0cv0287yv7p";
+          url = "mirror://luarocks/rustaceanvim-9.2.2-2.rockspec";
+          sha256 = "0kar2pgkb0ijbgn8qqz0hb0ykydvpg5i79mc3889jc7h8vmqhba4";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.1.zip";
-        sha256 = "182z9nqjd5ycbq0fij2xdwbq2b5xr51wckcks50aiwim31cr52br";
+        url = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.2.zip";
+        sha256 = "1ygwwxd4vn6q0mi5qhyzaylq9jpyjqz9w29ck1xf4p58zbdk2ysw";
       };
 
       disabled = lua.luaversion != "5.1";
 
       meta = {
-        homepage = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.1.zip";
+        homepage = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.2.zip";
         maintainers = with lib.maintainers; [ mrcjkb ];
         license = lib.licenses.gpl2Only;
         description = "🦀 Supercharge your Rust experience in Neovim! A heavily modified fork of rust-tools.nvim";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index e6001aa7337a..c3a5d37ade6c 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -49,6 +49,8 @@
   pkg-config,
   readline,
   ripgrep,
+  rust-analyzer,
+  rustc,
   rustPlatform,
   sqlite,
   tree-sitter,
@@ -57,6 +59,7 @@
   util-linux,
   versionCheckHook,
   vimPlugins,
+  vscode-extensions,
   yajl,
   zip,
   zlib,
@@ -1183,14 +1186,25 @@ in
     ];
   };
 
-  rustaceanvim = prev.rustaceanvim.overrideAttrs {
+  rustaceanvim = prev.rustaceanvim.overrideAttrs (old: {
+    postPatch = (old.postPatch or "") + ''
+      substituteInPlace spec/integration/lsp_spec.lua \
+        --replace-fail '#[cfg(target_os = "linux")]' '#[cfg(any(target_os = "linux", target_os = "macos"))]'
+    '';
     doCheck = lua.luaversion == "5.1";
     nativeCheckInputs = [
       final.nlua
       final.bustedCheckHook
       writableTmpDirAsHomeHook
+      rust-analyzer
+      cargo
+      rustc
+      vscode-extensions.vadimcn.vscode-lldb.adapter
     ];
-  };
+    preCheck = ''
+      LUA_PATH="${vimPlugins.nvim-dap}/lua/?.lua;${vimPlugins.nvim-dap}/lua/?/init.lua;$LUA_PATH"
+    '';
+  });
 
   sofa = prev.sofa.overrideAttrs (old: {
     nativeBuildInputs = old.nativeBuildInputs ++ [
