From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellijPlugins: implement centralized updater
Date: Thu, 28 May 2026 09:03:26 +0000
Message-ID: <525143.patch.18d4c65b156e@nixpkgs.nixlore.dev>
In-Reply-To: <525143@nixpkgs.nixlore.dev>
References: <525143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525143/commits/18d4c65b156ef2643edce3857c8b26222d3b4300
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/README.md      | 23 ++++++++++++++++++-
 pkgs/by-name/ze/zellij/plugins/default.nix    | 13 +++++++----
 .../ze/zellij/plugins/updater/default.nix     | 16 +++++++++++++
 .../plugins/updater/gen-update-commands.nix   | 15 ++++++++++++
 .../ze/zellij/plugins/updater/update.sh       | 15 ++++++++++++
 5 files changed, 77 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/updater/default.nix
 create mode 100644 pkgs/by-name/ze/zellij/plugins/updater/gen-update-commands.nix
 create mode 100755 pkgs/by-name/ze/zellij/plugins/updater/update.sh

diff --git a/pkgs/by-name/ze/zellij/plugins/README.md b/pkgs/by-name/ze/zellij/plugins/README.md
index bf643ce98969..c3ad4440bfb9 100644
--- a/pkgs/by-name/ze/zellij/plugins/README.md
+++ b/pkgs/by-name/ze/zellij/plugins/README.md
@@ -74,10 +74,31 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/nim65s/jbz";
     changelog = "https://github.com/nim65s/jbz/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 })
 ```
 
 If you are wondering why `pkgsBuildBuild` is named like that, refer to
 [the docs on cross-compilation](https://nixos.org/manual/nixpkgs/unstable/#possible-dependency-types).
+
+## Updater script
+
+All updates are done in the `updater` directory. It runs [nix-update] on all
+derivations in the `zellijPlugins` set. You can specify extra arguments for
+nix-update using `passthru.updateScriptArgs`:
+
+```nix
+buildRustPackage {
+  # ...
+  passthru = {
+    runtimeDeps = with pkgsBuildBuild; [ things ];
+    updateScriptArgs = "--version=branch";
+  };
+}
+```
+
+If you specify `passthru.updateScript`, it will throw an error, because the
+centralized updater will still be run on your package. Currently, custom
+per-plugin updaters are not implemented.
+
+[nix-update]: https://github.com/Mic92/nix-update
diff --git a/pkgs/by-name/ze/zellij/plugins/default.nix b/pkgs/by-name/ze/zellij/plugins/default.nix
index 2fd950c0504e..afdb56ac20b9 100644
--- a/pkgs/by-name/ze/zellij/plugins/default.nix
+++ b/pkgs/by-name/ze/zellij/plugins/default.nix
@@ -38,9 +38,10 @@ let
 
       passthru = pkg.passthru or { } // {
         unwrapped = pkg;
-        updateScript = pkg.passthru.updateScript or nix-update-script {
-          attrPath = "zellijPlugins.${attrName}.unwrapped";
-        };
+        updateScript =
+          assert lib.assertMsg (!pkg.passthru or { } ? updateScript)
+            "zellijPlugins.${attrName}: Currently, custom per-plugin updater scripts are not implemented. Refer to `pkgs/by-name/ze/zellij/plugins/README.md`";
+          null;
       };
 
       meta = pkg.meta // {
@@ -50,4 +51,8 @@ let
     });
   rustPlugins = lib.mapAttrs wrapper (callPackage ./rust { });
 in
-rustPlugins // { inherit wrapper; }
+rustPlugins
+// {
+  inherit wrapper;
+  _updater = callPackage ./updater { };
+}
diff --git a/pkgs/by-name/ze/zellij/plugins/updater/default.nix b/pkgs/by-name/ze/zellij/plugins/updater/default.nix
new file mode 100644
index 000000000000..223a2240a06f
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/updater/default.nix
@@ -0,0 +1,16 @@
+{ stdenvNoCC }:
+stdenvNoCC.mkDerivation {
+  pname = "zellij-plugins-updater";
+  version = "2026-05-28";
+
+  src = ./default.nix;
+  dontUnpack = true;
+
+  buildPhase = ''
+    cp $src $out
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta.description = "This is an internal hack to trigger @r-ryanthm on Zellij plugins";
+}
diff --git a/pkgs/by-name/ze/zellij/plugins/updater/gen-update-commands.nix b/pkgs/by-name/ze/zellij/plugins/updater/gen-update-commands.nix
new file mode 100644
index 000000000000..44276daea886
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/updater/gen-update-commands.nix
@@ -0,0 +1,15 @@
+{
+  pkgsPath ? ./.,
+}:
+let
+  pkgs = import pkgsPath { };
+  inherit (pkgs) lib;
+
+  filtered = lib.filterAttrs (
+    name: value: lib.isDerivation value && name != "_updater"
+  ) pkgs.zellijPlugins;
+
+  genCommand =
+    name: plugin: "nix-update 'zellijPlugins.${name}.unwrapped' ${plugin.updateScriptArgs or ""}";
+in
+lib.mapAttrsToList genCommand filtered
diff --git a/pkgs/by-name/ze/zellij/plugins/updater/update.sh b/pkgs/by-name/ze/zellij/plugins/updater/update.sh
new file mode 100755
index 000000000000..04781bd4b307
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/updater/update.sh
@@ -0,0 +1,15 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p nix-update
+set -xeuo pipefail
+IFS=$'\n\t'
+
+readarray -t commands < <(
+  nix-instantiate --eval --json --strict --arg pkgsPath ./. \
+    pkgs/by-name/ze/zellij/plugins/updater/gen-update-commands.nix \
+  | jq -r '.[]'
+)
+for command in "${commands[@]}"; do
+  bash -c "$command"
+done
+
+sed -i "s/version = .*/version = \"$(date --iso-8601)\";/" pkgs/by-name/ze/zellij/plugins/updater/default.nix
