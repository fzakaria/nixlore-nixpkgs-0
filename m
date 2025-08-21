From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: Add "nlsSupport" option
Date: Thu, 21 Aug 2025 23:36:03 +0000
Message-ID: <435712.patch.14b2475a7479@nixpkgs.nixlore.dev>
In-Reply-To: <435712@nixpkgs.nixlore.dev>
References: <435712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435712/commits/14b2475a74793673610c64a660909ac22fdcdd4c
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no-rebuild change, since this option is "true" by default.

Ideally, locale files would be a separate output, and "nlsSupport" would
merely control what outputs are included into "buildEnv" instead of
causing re-compilation of C code, but I don't know how to do it.
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 56fa25d308aa..2ce6638458f5 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -15,6 +15,7 @@
   treesitter-parsers ? import ./treesitter-parsers.nix { inherit fetchurl; },
   fixDarwinDylibNames,
   glibcLocales ? null,
+  nlsSupport ? true,
   procps ? null,
   versionCheckHook,
   nix-update-script,
@@ -195,7 +196,7 @@ stdenv.mkDerivation (
       # That's because all dependencies were found and
       # third-party/CMakeLists.txt is not read at all.
       (lib.cmakeBool "USE_BUNDLED" false)
-      (lib.cmakeBool "ENABLE_TRANSLATIONS" true)
+      (lib.cmakeBool "ENABLE_TRANSLATIONS" nlsSupport)
     ]
     ++ (
       if lua.pkgs.isLuaJIT then
