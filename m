From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] writers.makeLuaWriter: honor libraries
Date: Fri, 16 Oct 2026 00:25:18 +0000
Message-ID: <574653.patch.33a530dd2f53@nixpkgs.nixlore.dev>
In-Reply-To: <574653@nixpkgs.nixlore.dev>
References: <574653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574653/commits/33a530dd2f5329e8f34a246015f273986f056ca2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the runtime interpreter with the requested modules instead of
silently ignoring them. Reuse Lua package environments so native and
propagated modules load without duplicating search-path handling.

Assisted-by: Codex (GPT-6.1-Sol)
---
 doc/release-notes/rl-2611.section.md   |  3 +-
 pkgs/build-support/writers/scripts.nix | 11 ++---
 pkgs/build-support/writers/test.nix    | 57 ++++++++++++++++++--------
 3 files changed, 46 insertions(+), 25 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ab4596fbd8ed..f4573443e7f8 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -258,7 +258,8 @@
 - `lua`, `lua5` and `luaPackages` now resolve to Lua 5.5.
 
 - `writers.writeLua` and `writers.writeLuaBin` now use Lua 5.5 (`lua5_5`) instead of `lua5_2_compat`.
-  To retain the previous interpreter, use `pkgs.writers.makeLuaWriter pkgs.lua5_2_compat pkgs.lua5_2_compat.pkgs pkgs.buildPackages.lua5_2_compat.pkgs`.
+  Their `libraries` argument is now honored; use `lua55Packages` for these libraries.
+  To retain the previous interpreter, use `pkgs.writers.makeLuaWriter pkgs.lua5_2_compat pkgs.lua5_2_compat.pkgs pkgs.buildPackages.lua5_2_compat.pkgs`, with libraries from `pkgs.lua5_2_compat.pkgs`.
 
 - `luaPackages.lrexlib-pcre` has been removed as part of the process to fully migrate from the end-of-life PRCE library to PCRE2. `luaPackages.lrexlib-pcre2` and multiple other versions of lrexlib can be used instead.
 
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 69f9d3ffec13..01e5677a72ea 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -977,11 +977,8 @@ rec {
     makeScriptWriter (
       (removeAttrs args [ "libraries" ])
       // {
-        interpreter = lua.interpreter;
-        # if libraries == []
-        # then lua.interpreter
-        # else (lua.withPackages (ps: libraries)).interpreter
-        # This should support packages! I just cant figure out why some dependency collision happens whenever I try to run this.
+        interpreter =
+          if libraries == [ ] then lua.interpreter else (lua.withPackages (_: libraries)).interpreter;
         check = (
           writeDash "luacheck.sh" ''
             exec ${buildLuaPackages.luacheck}/bin/luacheck "$1"
@@ -999,8 +996,8 @@ rec {
     ## `pkgs.writers.writeLua` usage example
 
     ```nix
-    writeLua "test_lua" { libraries = [ pkgs.luaPackages.say ]; } ''
-      s = require("say")
+    writeLua "test_lua" { libraries = [ pkgs.lua55Packages.say ]; } ''
+      local s = require("say")
       s:set_namespace("en")
 
       s:set('money', 'I have %s dollars')
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 8746e8157a97..cb5518113436 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -1,6 +1,7 @@
 {
   haskellPackages,
   lib,
+  lua55Packages,
   guile-lib,
   akkuPackages,
   katex,
@@ -199,23 +200,13 @@ recurseIntoAttrs {
     #  print(y[0]['test'])
     #'');
 
-    # Could not test this because of external package issues :(
-    #lua = writeLuaBin "test-writers-lua-bin" { libraries = [ pkgs.luaPackages.say ]; } ''
-    #  s = require("say")
-    #  s:set_namespace("en")
-
-    #  s:set('money', 'I have %s dollars')
-    #  s:set('wow', 'So much money!')
-
-    #  print(s('money', {1000})) -- I have 1000 dollars
-
-    #  s:set_namespace("fr") -- switch to french!
-    #  s:set('wow', "Tant d'argent!")
-
-    #  print(s('wow')) -- Tant d'argent!
-    #  s:set_namespace("en")  -- switch back to english!
-    #  print(s('wow')) -- So much money!
-    #'';
+    lua = expectSuccessBin (
+      writeLuaBin "test-writers-lua-bin" { libraries = [ lua55Packages.say ]; } ''
+        local s = require("say")
+        s:set("result", "success")
+        print(s("result"))
+      ''
+    );
 
     #ruby = expectSuccessBin (writeRubyBin "test-writers-ruby-bin" { libraries = [ rubyPackages.rubocop ]; } ''
     #puts "This should work!"
@@ -444,6 +435,21 @@ recurseIntoAttrs {
       ''
     );
 
+    luaCModule = expectSuccess (
+      writeLua "test-writers-lua-c-module" { libraries = [ lua55Packages.luafilesystem ]; } ''
+        local lfs = require("lfs")
+        assert(lfs.attributes(".", "mode") == "directory")
+        print("success")
+      ''
+    );
+
+    luaTransitive = expectSuccess (
+      writeLua "test-writers-lua-transitive" { libraries = [ lua55Packages.luacov ]; } ''
+        assert(type(require("datafile")) == "table")
+        print("success")
+      ''
+    );
+
     luaInvalidSyntax = testers.testBuildFailure (
       writeLuaBin "test-writers-lua-invalid-syntax" { } ''
         local =
@@ -626,6 +632,23 @@ recurseIntoAttrs {
         ''
     );
 
+    lua = expectSuccess (
+      writeLua "test-writers-wrapping-lua"
+        {
+          libraries = [ lua55Packages.say ];
+          makeWrapperArgs = [
+            "--set"
+            "WRITER_RESULT"
+            "success"
+          ];
+        }
+        ''
+          local s = require("say")
+          s:set("result", os.getenv("WRITER_RESULT"))
+          print(s("result"))
+        ''
+    );
+
     rust = expectSuccess (
       writeRust "test-writers-wrapping-rust"
         {
