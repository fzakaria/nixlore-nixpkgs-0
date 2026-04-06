From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.grug-far-nvim: prevent screenshot tests from failing
Date: Mon, 06 Apr 2026 21:33:43 +0000
Message-ID: <507388.patch.45396e09f539@nixpkgs.nixlore.dev>
In-Reply-To: <507388@nixpkgs.nixlore.dev>
References: <507388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507388/commits/45396e09f53918e5f7bfc89257535fb5d6671e86
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 42b5073f727c..be5a0eed1001 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -238,7 +238,12 @@ in
     checkPhase = ''
       runHook preCheck
       # feel free to disable/adjust the tests
-      rm tests/base/test_apply.lua tests/base/test_vimscript_interpreter.lua
+      rm \
+        tests/base/test_apply.lua \
+        tests/base/test_vimscript_interpreter.lua \
+        # screenshot tests are brittle, as they are meant to be run against very
+        # specific Neovim/ripgrep/ast-grep versions.
+        tests/screenshot/*
 
       # Dependencies needed in special location
       mkdir -p deps/{ripgrep,astgrep}
