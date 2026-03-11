From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: update sbarlua to lua 5.5
Date: Wed, 11 Mar 2026 08:05:01 +0000
Message-ID: <498766.patch.7da3071e5b9c@nixpkgs.nixlore.dev>
In-Reply-To: <498766@nixpkgs.nixlore.dev>
References: <498766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498766/commits/7da3071e5b9ca72196e8a5d14e17cbe860278e87
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/sb/sbarlua/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sb/sbarlua/package.nix b/pkgs/by-name/sb/sbarlua/package.nix
index 1d7bdfc4a870..5c43c7e88674 100644
--- a/pkgs/by-name/sb/sbarlua/package.nix
+++ b/pkgs/by-name/sb/sbarlua/package.nix
@@ -2,31 +2,34 @@
   lib,
   fetchFromGitHub,
   gcc,
-  lua54Packages,
+  lua55Packages,
   readline,
 }:
-lua54Packages.buildLuaPackage {
+lua55Packages.buildLuaPackage {
   pname = "sbarLua";
-  version = "0-unstable-2024-08-12";
+  version = "0-unstable-2026-03-06";
 
   src = fetchFromGitHub {
     owner = "FelixKratz";
     repo = "SbarLua";
-    rev = "437bd2031da38ccda75827cb7548e7baa4aa9978";
-    hash = "sha256-F0UfNxHM389GhiPQ6/GFbeKQq5EvpiqQdvyf7ygzkPg=";
+    rev = "dba9cc421b868c918d5c23c408544a28aadf2f2f";
+    hash = "sha256-lhLTrdufA3ALJ2S5HLdgNOr5seWIWEHkVhZNPObzbvI=";
   };
 
   nativeBuildInputs = [ gcc ];
 
   buildInputs = [ readline ];
 
-  makeFlags = [ "INSTALL_DIR=$(out)/lib/lua/${lua54Packages.lua.luaversion}" ];
+  makeFlags = [ "INSTALL_DIR=$(out)/lib/lua/${lua55Packages.lua.luaversion}" ];
 
   meta = {
     description = "Lua API for SketchyBar";
     homepage = "https://github.com/FelixKratz/SbarLua/";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.khaneliman ];
+    maintainers = [
+      lib.maintainers.khaneliman
+      lib.maintainers.kaynetik
+    ];
     platforms = lib.platforms.darwin;
   };
 }
