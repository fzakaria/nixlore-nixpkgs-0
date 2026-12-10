From: "PierreBorine" <git@thecakeis.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.restore: remove as deprecated
Date: Thu, 10 Dec 2026 01:06:49 +0000
Message-ID: <600115.patch.005dd31da04c@nixpkgs.nixlore.dev>
In-Reply-To: <600115@nixpkgs.nixlore.dev>
References: <600115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600115/commits/005dd31da04cfb50eaa860bbdd88e3745b78e2de
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed because the upstream project was officially deprecated on
2026-09-08
---
 pkgs/by-name/ya/yazi/plugins/aliases.nix      | 14 +++++++++
 pkgs/by-name/ya/yazi/plugins/default.nix      | 29 ++++++++++++++-----
 .../ya/yazi/plugins/restore/default.nix       | 23 ---------------
 3 files changed, 35 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/aliases.nix
 delete mode 100644 pkgs/by-name/ya/yazi/plugins/restore/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/aliases.nix b/pkgs/by-name/ya/yazi/plugins/aliases.nix
new file mode 100644
index 000000000000..5cf5d4cf1756
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/aliases.nix
@@ -0,0 +1,14 @@
+# Deprecated aliases - for backward compatibility
+lib: _final: prev:
+let
+  checkInPlugins =
+    name: alias:
+    if builtins.hasAttr name prev then throw "Alias ${name} is still in yaziPlugins" else alias;
+
+  mapAliases = lib.mapAttrs checkInPlugins;
+in
+mapAliases {
+  # keep-sorted start block=yes
+  restore = throw "'yaziPlugins.restore' has been removed as the upstream project was deprecated on 2026-09-08"; # added 2026-12-10
+  # keep-sorted end
+}
diff --git a/pkgs/by-name/ya/yazi/plugins/default.nix b/pkgs/by-name/ya/yazi/plugins/default.nix
index e028c313b148..fd0ff66c60a4 100644
--- a/pkgs/by-name/ya/yazi/plugins/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/default.nix
@@ -1,10 +1,13 @@
 {
   lib,
+  config,
   callPackage,
   stdenvNoCC,
   writeShellScript,
 }:
 let
+  inherit (lib) extends;
+
   root = ./.;
   updateScript = ./update.py;
 
@@ -12,7 +15,7 @@ let
     constructDrv = stdenvNoCC.mkDerivation;
 
     extendDrvArgs =
-      finalAttrs:
+      _finalAttrs:
       {
         pname,
         src,
@@ -72,12 +75,22 @@ let
   };
 
   call = name: callPackage (root + "/${name}") { inherit mkYaziPlugin; };
+
+  initialPackages = _self: { };
+
+  aliases = final: prev: lib.optionalAttrs config.allowAliases (import ./aliases.nix lib final prev);
+
+  plugins =
+    _final: _prev:
+    lib.pipe root [
+      builtins.readDir
+      (lib.filterAttrs (_: type: type == "directory"))
+      (builtins.mapAttrs (name: _: call name))
+    ];
 in
-lib.pipe root [
-  builtins.readDir
-  (lib.filterAttrs (_: type: type == "directory"))
-  (builtins.mapAttrs (name: _: call name))
+lib.pipe initialPackages [
+  (extends plugins)
+  (extends aliases)
+  (extends (_: _: { inherit mkYaziPlugin; }))
+  lib.makeExtensible
 ]
-// {
-  inherit mkYaziPlugin;
-}
diff --git a/pkgs/by-name/ya/yazi/plugins/restore/default.nix b/pkgs/by-name/ya/yazi/plugins/restore/default.nix
deleted file mode 100644
index 2ff1df18bd8e..000000000000
--- a/pkgs/by-name/ya/yazi/plugins/restore/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  mkYaziPlugin,
-}:
-mkYaziPlugin {
-  pname = "restore.yazi";
-  version = "0-unstable-2026-09-08";
-
-  src = fetchFromGitHub {
-    owner = "boydaihungst";
-    repo = "restore.yazi";
-    rev = "864dd054e0c8029dc90e8a62067945cf053d6533";
-    hash = "sha256-HRnHjCTvcuX0R2uDQQRqCF8sWtIquSyt8veSgk7MTqk=";
-  };
-
-  meta = {
-    description = "Undo/Recover trashed files/folders";
-    homepage = "https://github.com/boydaihungst/restore.yazi";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ khaneliman ];
-  };
-}
