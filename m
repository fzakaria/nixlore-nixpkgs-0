From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/writers: clarify Lua 5.5 migration limits
Date: Fri, 16 Oct 2026 00:25:10 +0000
Message-ID: <574652.patch.118fef8e58e3@nixpkgs.nixlore.dev>
In-Reply-To: <574652@nixpkgs.nixlore.dev>
References: <574652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574652/commits/118fef8e58e33522fc92c2e500e98a0f0ad248fe
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Name the removed compatibility globals and current luacheck limits so
runtime support is not confused with build-time validation. Explain
how to retain the legacy binary output layout.

Assisted-by: Codex (GPT-6.1-Sol)
---
 doc/release-notes/rl-2611.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ab4596fbd8ed..8716e32cbb79 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -258,7 +258,10 @@
 - `lua`, `lua5` and `luaPackages` now resolve to Lua 5.5.
 
 - `writers.writeLua` and `writers.writeLuaBin` now use Lua 5.5 (`lua5_5`) instead of `lua5_2_compat`.
+  Replace compatibility globals such as `loadstring` and `unpack` with `load` and `table.unpack`.
+  Luacheck 1.2.0 rejects `global` declarations and flags `table.create`, so some valid Lua 5.5 scripts still fail the build-time check.
   To retain the previous interpreter, use `pkgs.writers.makeLuaWriter pkgs.lua5_2_compat pkgs.lua5_2_compat.pkgs pkgs.buildPackages.lua5_2_compat.pkgs`.
+  For a `writeLuaBin` replacement, pass `"/bin/<name>"` as the output name.
 
 - `luaPackages.lrexlib-pcre` has been removed as part of the process to fully migrate from the end-of-life PRCE library to PCRE2. `luaPackages.lrexlib-pcre2` and multiple other versions of lrexlib can be used instead.
 
