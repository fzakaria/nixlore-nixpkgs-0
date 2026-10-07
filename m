From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.luacheck: add versionCheckHook
Date: Wed, 07 Oct 2026 00:03:27 +0000
Message-ID: <571109.patch.ee574e15e23a@nixpkgs.nixlore.dev>
In-Reply-To: <571109@nixpkgs.nixlore.dev>
References: <571109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571109/commits/ee574e15e23a9d270ea0f8db2d0d8657ff34fd52
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

luacheck 1.2.0 built fine on Lua 5.5 but failed at startup, so the
breakage only showed up for users. Run `luacheck --version` as an
install check for every Lua package set.

The check matches the "Luacheck: <version>" banner rather than the bare
version: a startup traceback prints the store path, which contains the
version too, so a bare match would pass on a crash. Building without
the Lua 5.5 patch now fails in this check.

Assisted-by: Claude Code (GPT-6.1-sol)
Assisted-by: Claude (Opus 5.5)
---
 pkgs/development/lua-modules/overrides.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 0f7fbe98a018..f451729442dd 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -585,6 +585,14 @@ in
       })
     ];
 
+    nativeInstallCheckInputs = [ versionCheckHook ];
+    doInstallCheck = true;
+    versionCheckProgramArg = "--version";
+    # $version carries the rockspec revision (1.2.0-1).
+    preVersionCheck = ''
+      version="Luacheck: ''${version%-*}"
+    '';
+
     meta = old.meta // {
       mainProgram = "luacheck";
     };
