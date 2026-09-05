From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tally: init at 1.0
Date: Sat, 05 Sep 2026 17:06:16 +0000
Message-ID: <560260.patch.1d54e178245b@nixpkgs.nixlore.dev>
In-Reply-To: <560260@nixpkgs.nixlore.dev>
References: <560260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560260/commits/1d54e178245b176570e189898d3e8386015eadd5
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tally/package.nix             | 72 +++++++++++++++++++
 .../ta/tally/remove-impure-paths.patch        | 16 +++++
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/ta/tally/package.nix
 create mode 100644 pkgs/by-name/ta/tally/remove-impure-paths.patch

diff --git a/pkgs/by-name/ta/tally/package.nix b/pkgs/by-name/ta/tally/package.nix
new file mode 100644
index 000000000000..83d5dfa86b83
--- /dev/null
+++ b/pkgs/by-name/ta/tally/package.nix
@@ -0,0 +1,72 @@
+{
+  fetchFromCodeberg,
+  glib,
+  gobject-introspection,
+  lib,
+  libadwaita,
+  lua5_5,
+  stdenv,
+  wrapGAppsHook4,
+}:
+let
+  luaEnv = lua5_5.withPackages (
+    p: with p; [
+      luagobject
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tally";
+  version = "1.0";
+
+  src = fetchFromCodeberg {
+    owner = "vtrlx";
+    repo = "tally";
+    tag = finalAttrs.version;
+    hash = "sha256-teHI2xCJzabO3WfNsIYO+Tk84qR2NXE2mULljtb8DDU=";
+  };
+
+  patches = [
+    ./remove-impure-paths.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace main.lua \
+      --replace-fail '/app/data' '${placeholder "out"}/data'
+  '';
+
+  nativeBuildInputs = [
+    glib # for glib-compile-resources
+    gobject-introspection
+    luaEnv
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    luaEnv
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  postInstall = ''
+    gappsWrapperArgs+=(
+      --prefix LUA_PATH ';' '${lua5_5.pkgs.luaLib.genLuaPathAbsStr luaEnv}'
+      --prefix LUA_CPATH ';' '${lua5_5.pkgs.luaLib.genLuaCPathAbsStr luaEnv}'
+    )
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Keep track of things with tally counters";
+    homepage = "https://vtrlx.ca/apps/tally.html";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "tally";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.gnome-circle ];
+  };
+})
diff --git a/pkgs/by-name/ta/tally/remove-impure-paths.patch b/pkgs/by-name/ta/tally/remove-impure-paths.patch
new file mode 100644
index 000000000000..ed6ca519ae20
--- /dev/null
+++ b/pkgs/by-name/ta/tally/remove-impure-paths.patch
@@ -0,0 +1,16 @@
+diff --git a/main.lua b/main.lua
+index 3ccbe76..5c5ba7c 100644
+--- a/main.lua
++++ b/main.lua
+@@ -71,11 +71,6 @@ end
+ 
+ -- SECTION: Imports and app initialization
+ 
+-do -- Update package paths so they only use Flatpak
+-	local vernum = _VERSION:gsub("Lua ", "")
+-	package.cpath = ("/app/lib/lua/%s/?.so"):format(vernum)
+-	package.path = ("/app/share/lua/%s/?.lua;/app/share/lua/%s/?/init.lua"):format(vernum, vernum)
+-end
+ 
+ local LuaGObject = require "LuaGObject"
+ local Adw = LuaGObject.require "Adw"
