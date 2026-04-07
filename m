From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.grug-far-nvim: prevent screenshot tests from failing (2)
Date: Tue, 07 Apr 2026 13:24:03 +0000
Message-ID: <507612.patch.dc3e0601fb1c@nixpkgs.nixlore.dev>
In-Reply-To: <507612@nixpkgs.nixlore.dev>
References: <507612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507612/commits/dc3e0601fb1c0877a425d6d15a1d38281edaf38f
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index be5a0eed1001..e1d551282b46 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -240,10 +240,11 @@ in
       # feel free to disable/adjust the tests
       rm \
         tests/base/test_apply.lua \
-        tests/base/test_vimscript_interpreter.lua \
-        # screenshot tests are brittle, as they are meant to be run against very
-        # specific Neovim/ripgrep/ast-grep versions.
-        tests/screenshot/*
+        tests/base/test_vimscript_interpreter.lua
+
+      # screenshot tests are brittle, as they are meant to be run against very
+      # specific Neovim/ripgrep/ast-grep versions.
+      rm -rf tests/screenshots/*
 
       # Dependencies needed in special location
       mkdir -p deps/{ripgrep,astgrep}
