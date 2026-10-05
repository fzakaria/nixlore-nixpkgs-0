From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] radare2: drop unused lua input
Date: Mon, 05 Oct 2026 05:57:09 +0000
Message-ID: <570393.patch.c7fbd346e230@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/c7fbd346e230e9deeb0a5ab8f793c8e9389ea094
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/radare2/default.nix | 5 +----
 pkgs/top-level/all-packages.nix                     | 7 +------
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index 5888d17bc7a2..4e6ed2481a76 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -11,7 +11,6 @@
   libusb-compat-0_1,
   libuv,
   libzip,
-  lua,
   lz4,
   meson,
   ninja,
@@ -28,7 +27,6 @@
   zydis,
   useX11 ? false,
   rubyBindings ? false,
-  luaBindings ? false,
 }:
 let
   binaryninja = fetchFromGitHub {
@@ -106,8 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     vte
     gtk2
   ]
-  ++ lib.optionals rubyBindings [ ruby ]
-  ++ lib.optionals luaBindings [ lua ];
+  ++ lib.optionals rubyBindings [ ruby ];
 
   propagatedBuildInputs = [
     # radare2 exposes r_lib which depends on these libraries
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa34cee341ef..51f5f59dc530 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5189,12 +5189,7 @@ with pkgs;
 
   pycritty = with python3Packages; toPythonApplication pycritty;
 
-  radare2 = callPackage ../development/tools/analysis/radare2 (
-    {
-      lua = lua5;
-    }
-    // (config.radare or { })
-  );
+  radare2 = callPackage ../development/tools/analysis/radare2 (config.radare or { });
 
   rizinPlugins = recurseIntoAttrs rizin.plugins;
 
