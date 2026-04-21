From: "Nikolaos Karaolidis" <nick@karaolidis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidianPlugins & obsidianThemes: init
Date: Tue, 21 Apr 2026 15:29:48 +0000
Message-ID: <512118.patch.ddbf90ba9bfa@nixpkgs.nixlore.dev>
In-Reply-To: <512118@nixpkgs.nixlore.dev>
References: <512118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512118/commits/ddbf90ba9bfaccf09a376008b9af310cb05b836c
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nikolaos Karaolidis <nick@karaolidis.com>
---
 pkgs/by-name/ob/obsidian/plugins/default.nix | 18 ++++++++++++++++++
 pkgs/by-name/ob/obsidian/themes/default.nix  | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 ++++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ob/obsidian/plugins/default.nix
 create mode 100644 pkgs/by-name/ob/obsidian/themes/default.nix

diff --git a/pkgs/by-name/ob/obsidian/plugins/default.nix b/pkgs/by-name/ob/obsidian/plugins/default.nix
new file mode 100644
index 000000000000..ec300053bd08
--- /dev/null
+++ b/pkgs/by-name/ob/obsidian/plugins/default.nix
@@ -0,0 +1,18 @@
+{
+  lib,
+  callPackage,
+}:
+let
+  root = ./.;
+
+  assertManifestId =
+    name: pkg:
+    lib.trivial.warnIf (!(pkg ? manifestId))
+      "Plugin '${name}' is missing passthru.manifestId - plugins should define this to identify themselves"
+      pkg;
+in
+lib.pipe root [
+  builtins.readDir
+  (lib.filterAttrs (_: type: type == "directory"))
+  (builtins.mapAttrs (name: pkg: assertManifestId name (callPackage (root + "/${name}") { })))
+]
diff --git a/pkgs/by-name/ob/obsidian/themes/default.nix b/pkgs/by-name/ob/obsidian/themes/default.nix
new file mode 100644
index 000000000000..df8537482da9
--- /dev/null
+++ b/pkgs/by-name/ob/obsidian/themes/default.nix
@@ -0,0 +1,18 @@
+{
+  lib,
+  callPackage,
+}:
+let
+  root = ./.;
+
+  assertManifestId =
+    name: pkg:
+    lib.trivial.warnIf (!(pkg ? manifestId))
+      "Theme '${name}' is missing passthru.manifestId - themes should define this to identify themselves"
+      pkg;
+in
+lib.pipe root [
+  builtins.readDir
+  (lib.filterAttrs (_: type: type == "directory"))
+  (builtins.mapAttrs (name: pkg: assertManifestId name (callPackage (root + "/${name}") { })))
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e395e3bf8dff..5d9ebda4f343 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12417,6 +12417,10 @@ with pkgs;
 
   radicle-node-unstable = callPackage ../by-name/ra/radicle-node/unstable.nix { };
 
+  obsidianPlugins = recurseIntoAttrs (callPackage ../by-name/ob/obsidian/plugins { });
+
+  obsidianThemes = recurseIntoAttrs (callPackage ../by-name/ob/obsidian/themes { });
+
   olivetin-3k = callPackage ../by-name/ol/olivetin/3k.nix { };
 
   newlib-nano = newlib.override {
