From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] writers.writeLua: use Lua 5.5
Date: Fri, 16 Oct 2026 00:25:09 +0000
Message-ID: <574652.patch.3efed629cae2@nixpkgs.nixlore.dev>
In-Reply-To: <574652@nixpkgs.nixlore.dev>
References: <574652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574652/commits/3efed629cae237bdcb3daf12795a4fffeebce184
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select matching Lua 5.5 runtime and build-platform package sets now
that luacheck starts correctly on 5.5. Keep the custom-interpreter
factory available for scripts that need Lua 5.2 compatibility.

Assisted-by: Codex (GPT-6.1-Sol)
---
 doc/release-notes/rl-2611.section.md   | 3 +++
 pkgs/build-support/writers/scripts.nix | 2 +-
 pkgs/build-support/writers/test.nix    | 8 ++++++++
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 428205306995..ab4596fbd8ed 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -257,6 +257,9 @@
 
 - `lua`, `lua5` and `luaPackages` now resolve to Lua 5.5.
 
+- `writers.writeLua` and `writers.writeLuaBin` now use Lua 5.5 (`lua5_5`) instead of `lua5_2_compat`.
+  To retain the previous interpreter, use `pkgs.writers.makeLuaWriter pkgs.lua5_2_compat pkgs.lua5_2_compat.pkgs pkgs.buildPackages.lua5_2_compat.pkgs`.
+
 - `luaPackages.lrexlib-pcre` has been removed as part of the process to fully migrate from the end-of-life PRCE library to PCRE2. `luaPackages.lrexlib-pcre2` and multiple other versions of lrexlib can be used instead.
 
 - `hostapd` was upgraded to version 2.12+, which moves move supported, basic, and beacon transmission rate configuration to be at BSS level instead of per-radio for all BSSs. Refer to the [upstream example config](https://git.w1.fi/cgit/hostap/plain/hostapd/hostapd.conf) for details.
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 489bb63be53f..69f9d3ffec13 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1019,7 +1019,7 @@ rec {
 
     :::
   */
-  writeLua = makeLuaWriter pkgs.lua5_2_compat pkgs.lua52Packages buildPackages.lua52Packages;
+  writeLua = makeLuaWriter pkgs.lua5_5 pkgs.lua55Packages buildPackages.lua55Packages;
 
   writeLuaBin = name: writeLua "/bin/${name}";
 
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 7ec0d359719d..8746e8157a97 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -36,6 +36,7 @@ let
     writeJSBin
     writeJSON
     writeLua
+    writeLuaBin
     writeNim
     writeNimBin
     writeNu
@@ -438,10 +439,17 @@ recurseIntoAttrs {
 
     luaNoLibs = expectSuccess (
       writeLua "test-writers-lua-no-libs" { } ''
+        assert(_VERSION == "Lua 5.5")
         print("success")
       ''
     );
 
+    luaInvalidSyntax = testers.testBuildFailure (
+      writeLuaBin "test-writers-lua-invalid-syntax" { } ''
+        local =
+      ''
+    );
+
     rubyNoLibs = expectSuccess (
       writeRuby "test-writers-ruby-no-libs" { } ''
         puts "success"
