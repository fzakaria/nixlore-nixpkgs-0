From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.luagobject: init at 0.10.5-1
Date: Sat, 05 Sep 2026 17:06:15 +0000
Message-ID: <560260.patch.b3a5c4f8f0ed@nixpkgs.nixlore.dev>
In-Reply-To: <560260@nixpkgs.nixlore.dev>
References: <560260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560260/commits/b3a5c4f8f0ed407f1e6720c151b7a0dc775bfa1b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../lua-modules/generated-packages.nix        | 41 +++++++++++++++++++
 pkgs/development/lua-modules/overrides.nix    | 10 +++++
 3 files changed, 52 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 3c509e9e2f52..be4c0c88131f 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -92,6 +92,7 @@ luaevent,,,,,,
 luaexpat,,,,,,arobyn flosse
 luaffi,,,https://luarocks.org/dev,,,
 luafilesystem,,,,,,flosse alerque
+luagobject,,,,,,hythera
 lualdap,,,,,,aanderse
 lualine.nvim,,,https://luarocks.org/dev,,,
 lualogging,,,,,,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 2760474d071f..b53f4e9c48ed 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -3470,6 +3470,47 @@ final: prev: {
     }
   ) { };
 
+  luagobject = callPackage (
+    {
+      buildLuarocksPackage,
+      fetchFromGitHub,
+      fetchurl,
+      luaOlder,
+    }:
+    buildLuarocksPackage {
+      pname = "luagobject";
+      version = "0.10.5-1";
+      knownRockspec =
+        (fetchurl {
+          url = "mirror://luarocks/luagobject-0.10.5-1.rockspec";
+          sha256 = "0iqazv1h7ymiqn21xcnzm54wkdgz3v3hzgc7brmhsjl0swzlmxq9";
+        }).outPath;
+      src = fetchFromGitHub {
+        owner = "vtrlx";
+        repo = "LuaGObject";
+        tag = "0.10.5";
+        hash = "sha256-ZqOvG8OcnpiYEbgE3lZsihsuvrkTcOvB3V9MEYKODh0=";
+      };
+
+      disabled = luaOlder "5.1";
+
+      meta = {
+        homepage = "https://github.com/vtrlx/LuaGObject";
+        maintainers = with lib.maintainers; [ hythera ];
+        license = lib.licenses.AND [
+          lib.licenses.mit
+          lib.licenses.x11
+        ];
+        description = "Use GObject libraries from Lua";
+        longDescription = ''
+          Dynamically bind to any GObject-based library which supports
+          		GObject-Introspection—such as Gtk, Adwaita, Glib, and more—allowing the
+          		use of these libraries directly from Lua.
+          	'';
+      };
+    }
+  ) { };
+
   lualdap = callPackage (
     {
       buildLuarocksPackage,
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 0bbadc0ac269..ac6cc0597923 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -657,6 +657,16 @@ in
     };
   });
 
+  luagobject = prev.luagobject.overrideAttrs (old: {
+    nativeBuildInputs = old.nativeBuildInputs ++ [
+      pkg-config
+    ];
+    buildInputs = [
+      glib
+      gobject-introspection
+    ];
+  });
+
   lualdap = prev.lualdap.overrideAttrs (_: {
     externalDeps = [
       {
