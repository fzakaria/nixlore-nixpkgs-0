From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/writers: clarify Lua 5.5 migration limits
Date: Fri, 16 Oct 2026 00:25:19 +0000
Message-ID: <574653.patch.b9b23ca8c988@nixpkgs.nixlore.dev>
In-Reply-To: <574653@nixpkgs.nixlore.dev>
References: <574653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574653/commits/b9b23ca8c9889b8417b13d9682c1744ba3026fce
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the migration guidance consistent with the default-writer PR.
Name checker and compatibility limits and explain the legacy binary
output name without changing library loading.

Assisted-by: Codex (GPT-6.1-Sol)
---
 doc/release-notes/rl-2611.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index f4573443e7f8..ebedb62c1a64 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -258,8 +258,11 @@
 - `lua`, `lua5` and `luaPackages` now resolve to Lua 5.5.
 
 - `writers.writeLua` and `writers.writeLuaBin` now use Lua 5.5 (`lua5_5`) instead of `lua5_2_compat`.
+  Replace compatibility globals such as `loadstring` and `unpack` with `load` and `table.unpack`.
+  Luacheck 1.2.0 rejects `global` declarations and flags `table.create`, so some valid Lua 5.5 scripts still fail the build-time check.
   Their `libraries` argument is now honored; use `lua55Packages` for these libraries.
   To retain the previous interpreter, use `pkgs.writers.makeLuaWriter pkgs.lua5_2_compat pkgs.lua5_2_compat.pkgs pkgs.buildPackages.lua5_2_compat.pkgs`, with libraries from `pkgs.lua5_2_compat.pkgs`.
+  For a `writeLuaBin` replacement, pass `"/bin/<name>"` as the output name.
 
 - `luaPackages.lrexlib-pcre` has been removed as part of the process to fully migrate from the end-of-life PRCE library to PCRE2. `luaPackages.lrexlib-pcre2` and multiple other versions of lrexlib can be used instead.
 
