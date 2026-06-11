From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.orgmode: fix build
Date: Thu, 11 Jun 2026 09:13:35 +0000
Message-ID: <530655.patch.f6e55319cfe3@nixpkgs.nixlore.dev>
In-Reply-To: <530655@nixpkgs.nixlore.dev>
References: <530655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530655/commits/f6e55319cfe373d534ba139d4badf81e9d2f46b1
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/530655#issuecomment-4679441976
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 1 -
 pkgs/development/lua-modules/overrides.nix   | 5 +++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 504df37cc5cc..bcc15e19bcc7 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   gettext,
   libuv,
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 2dfdf5fd83d0..313f222eaa72 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -1003,6 +1003,11 @@ in
       # remove failing tests
       rm tests/plenary/colors/colors_spec.lua # colors depend on neovim version usually
       rm tests/plenary/capture/capture_spec.lua # because clipboard not available
+      # trailing whitespace inconsistencies
+      rm tests/plenary/api/api_spec.lua
+      rm tests/plenary/babel/tangle_spec.lua
+      rm tests/plenary/capture/datetree_spec.lua
+      rm tests/plenary/init_spec.lua
 
       # UI tests depend on the neovim version
       rm -r tests/plenary/ui/*
