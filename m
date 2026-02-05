From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks-packages-updater: remove nix-commands dependency
Date: Thu, 05 Feb 2026 16:54:57 +0000
Message-ID: <487348.patch.5245680c2553@nixpkgs.nixlore.dev>
In-Reply-To: <487348@nixpkgs.nixlore.dev>
References: <487348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487348/commits/5245680c25531061a418f89504b283883ae1b3c0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it functional without experimental features.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/lu/luarocks-packages-updater/package.nix | 2 ++
 pkgs/by-name/lu/luarocks-packages-updater/updater.py  | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/package.nix b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
index d597834c7bc0..1f799449c282 100644
--- a/pkgs/by-name/lu/luarocks-packages-updater/package.nix
+++ b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
@@ -1,5 +1,6 @@
 {
   nix,
+  nixfmt,
   makeWrapper,
   python3Packages,
   lib,
@@ -15,6 +16,7 @@ let
 
   path = lib.makeBinPath [
     nix
+    nixfmt
     nix-prefetch-scripts
     luarocks-nix
     lua5_1
diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index 8b70d01d41b0..2d9accce0351 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -161,8 +161,8 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
 
         print(f"updated {outfilename}")
 
-        # Format the generated file with nix fmt
-        subprocess.run(["nix", "fmt", outfilename], check=True)
+        # Format the generated file with nixfmt
+        subprocess.run(["nixfmt", outfilename], check=True)
 
     @property
     def attr_path(self):
