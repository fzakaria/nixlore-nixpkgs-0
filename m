From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.cqueues: install for the selected Lua interpreter
Date: Fri, 16 Oct 2026 14:20:17 +0000
Message-ID: <574857.patch.a900bc474b92@nixpkgs.nixlore.dev>
In-Reply-To: <574857@nixpkgs.nixlore.dev>
References: <574857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574857/commits/a900bc474b92e2c6adcd727645ff7404cc1e8328
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated rockspec may target the generator interpreter rather than the package interpreter. Rewriting only the build target leaves installation compiling a different target, which omits compatibility symbols on Lua 5.1, Lua 5.2 and LuaJIT when the selected rockspec targets Lua 5.5.

Normalize the install target and path variables alongside the existing build rewrite, and align disabled with the supported Lua range. Builds and scheduler/module-loading checks pass on Lua 5.1 through 5.5 and LuaJIT with both the current and Lua 5.5 rockspecs on x86_64-linux.

Assisted-by: Codex (GPT-6.1 Sol)
---
 pkgs/development/lua-modules/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 7900b1644928..4dfa4df1dadd 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -116,6 +116,9 @@ in
   });
 
   cqueues = prev.cqueues.overrideAttrs (old: {
+    # The rockspec below is rewritten to build for every supported Lua version.
+    disabled = luaOlder "5.1" || luaAtLeast "5.6";
+
     # Parse out a version number without the Lua version inserted
     version =
       let
@@ -162,6 +165,8 @@ in
         sed -Ei ''${rockspecFilename} \
           -e 's|lua == 5.[[:digit:]]|lua >= 5.1, <= 5.5|' \
           -e 's|build_target = "[^"]+"|build_target = "all"|' \
+          -e 's|install_target = "[^"]+"|install_target = "install${lua.luaversion}"|' \
+          -e 's|lua5[0-9](c?path)|lua${lib.replaceStrings [ "." ] [ "" ] lua.luaversion}\1|g' \
           -e 's|version = "[^"]+"|version = "${version}"|'
         specDir=$(dirname ''${rockspecFilename})
         cp ''${rockspecFilename} "$specDir/${pname}-${version}.rockspec"
