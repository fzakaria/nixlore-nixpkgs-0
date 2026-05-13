From: "Birdee" <85372418+BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Wed, 13 May 2026 09:34:44 +0000
Message-ID: <519733.patch.59633121bdc7@nixpkgs.nixlore.dev>
In-Reply-To: <519733@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733/commits/59633121bdc7fe76f78c16ea99289ed9aab65253
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neovim expects c modules to also be in the lua directory.
---
 .../editors/neovim/build-neovim-plugin.nix            | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
index 09be43bdf14f..4ed1b6badb73 100644
--- a/pkgs/applications/editors/neovim/build-neovim-plugin.nix
+++ b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
@@ -28,11 +28,12 @@ let
     version = attrs.version or old.version;
     __intentionallyOverridingVersion = true;
     rockspecVersion = old.rockspecVersion;
-
-    extraConfig = ''
-      -- to create a flat hierarchy
-      lua_modules_path = "lua"
-    '';
+    luarocksConfig = (old.luarocksConfig or { }) // {
+      # to create a flat hierarchy
+      lua_modules_path = "lua";
+      # neovim expects C modules to also be in the lua directory
+      lib_modules_path = "lua";
+    };
   });
 
   finalDrv = toVimPlugin (
