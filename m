From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.telescope-nvim: fix rockspec
Date: Tue, 11 Nov 2025 23:59:54 +0000
Message-ID: <460806.patch.bc922b8ef3d6@nixpkgs.nixlore.dev>
In-Reply-To: <460806@nixpkgs.nixlore.dev>
References: <460806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460806/commits/bc922b8ef3d6439f7166068a67da4bff33a0187d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was changed in repo, but has not been changed in luarocks rockspec we
fetch.

https://github.com/nvim-telescope/telescope.nvim/commit/7fb51c8255e8cf689fde6779ca581ab71e76dddd

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/development/lua-modules/overrides.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 979cafdd18c7..419e3e07117e 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -1181,6 +1181,14 @@ in
     '';
   });
 
+  telescope-nvim = prev.telescope-nvim.overrideAttrs {
+    # NOTE: Until luarocks rockspec is updated with changes from upstream repo
+    postConfigure = ''
+      substituteInPlace ''${rockspecFilename} \
+        --replace-fail "'autoload'," ""
+    '';
+  };
+
   # aliases
   cjson = prev.lua-cjson;
 }
