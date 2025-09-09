From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luarocks-packages-updater: include lua versions for script
Date: Tue, 09 Sep 2025 04:01:11 +0000
Message-ID: <441377.patch.5c031583bb30@nixpkgs.nixlore.dev>
In-Reply-To: <441377@nixpkgs.nixlore.dev>
References: <441377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441377/commits/5c031583bb30e51b6e77e610d6958c6dd0683380
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep getting failures/errors/etc relating to lua version not available.
Have just been manually reverting those failed changes, but figure it
makes more sense to just make the versions available for the updater to
use, when it's needed.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/lu/luarocks-packages-updater/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/package.nix b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
index 003c2b44ab8b..153b371bdcde 100644
--- a/pkgs/by-name/lu/luarocks-packages-updater/package.nix
+++ b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
@@ -6,6 +6,11 @@
   nix-prefetch-scripts,
   luarocks-nix,
   pluginupdate,
+  lua5_1,
+  lua5_2,
+  lua5_3,
+  lua5_4,
+  luajit,
 }:
 let
 
@@ -13,6 +18,11 @@ let
     nix
     nix-prefetch-scripts
     luarocks-nix
+    lua5_1
+    lua5_2
+    lua5_3
+    lua5_4
+    luajit
   ];
 
   attrs = builtins.fromTOML (builtins.readFile ./pyproject.toml);
