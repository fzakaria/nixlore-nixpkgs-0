From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages: fix propagation of dependencies added via overrideAttrs
Date: Wed, 18 Nov 2026 18:56:26 +0000
Message-ID: <590025.patch.9b80cb3d7950@nixpkgs.nixlore.dev>
In-Reply-To: <590025@nixpkgs.nixlore.dev>
References: <590025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590025/commits/9b80cb3d79502a59160e0b917181fd6ce1fdb4a0
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../interpreters/lua-5/tests/default.nix        | 14 ++++++++++++++
 pkgs/development/lua-modules/lib.nix            | 17 ++++++++++-------
 2 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/tests/default.nix b/pkgs/development/interpreters/lua-5/tests/default.nix
index 331d27d283c3..23b9282ea80d 100644
--- a/pkgs/development/interpreters/lua-5/tests/default.nix
+++ b/pkgs/development/interpreters/lua-5/tests/default.nix
@@ -125,4 +125,18 @@ lib.recurseIntoAttrs {
         touch $out
       '';
 
+  # Checks that dependencies added via overrideAttrs end up in Lua environments
+  checkOverriddenPropagatedBuildInputs =
+    let
+      base = lua.pkgs.toLuaModule (pkgs.runCommandLocal "test-pkg" { } "mkdir -p $out");
+      pkg = base.overrideAttrs (old: {
+        propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ [ lua.pkgs.cjson ];
+      });
+      luaEnv = lua.withPackages (_: [ pkg ]);
+    in
+    pkgs.runCommandLocal "test-${lua.name}-overridden-propagated-build-inputs" { } ''
+      ${luaEnv}/bin/lua -e "require'cjson'"
+      touch $out
+    '';
+
 }
diff --git a/pkgs/development/lua-modules/lib.nix b/pkgs/development/lua-modules/lib.nix
index 7b6598f6ee21..9f0afbe52c84 100644
--- a/pkgs/development/lua-modules/lib.nix
+++ b/pkgs/development/lua-modules/lib.nix
@@ -76,13 +76,16 @@ rec {
   */
   toLuaModule =
     drv:
-    drv.overrideAttrs (oldAttrs: {
-      # Use passthru in order to prevent rebuilds when possible.
-      passthru = (oldAttrs.passthru or { }) // {
-        luaModule = lua;
-        requiredLuaModules = requiredLuaModules drv.propagatedBuildInputs;
-      };
-    });
+    drv.overrideAttrs (
+      finalAttrs: oldAttrs: {
+        # Use passthru in order to prevent rebuilds when possible.
+        passthru = (oldAttrs.passthru or { }) // {
+          luaModule = lua;
+          # Use finalAttrs so dependencies added via overrideAttrs show up in Lua environments.
+          requiredLuaModules = requiredLuaModules (finalAttrs.propagatedBuildInputs or [ ]);
+        };
+      }
+    );
 
   /*
     generate a luarocks config conforming to:
