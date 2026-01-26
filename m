From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] joplin-desktop: simplify plugin build
Date: Mon, 26 Jan 2026 16:26:36 +0000
Message-ID: <484066.patch.b918f5ca4046@nixpkgs.nixlore.dev>
In-Reply-To: <484066@nixpkgs.nixlore.dev>
References: <484066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484066/commits/b918f5ca4046a048090f30c3d0bbd56baba6a75b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetching plugins as npm dependencies seems to be the default now, while
joplin-plugin-backup is an edge case (is patched and built from source).

(cherry picked from commit fda07bac84b897e468f0f2d36e44e8d527fb8102)
---
 .../by-name/jo/joplin-desktop/buildPlugin.nix | 44 ---------------
 .../joplin-desktop/joplin-plugin-backup.nix   | 38 +++++++++++++
 pkgs/by-name/jo/joplin-desktop/package.nix    | 54 +++++++------------
 .../jo/joplin-desktop/release-data.json       | 10 +---
 pkgs/by-name/jo/joplin-desktop/update.py      | 42 +++++----------
 5 files changed, 71 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/jo/joplin-desktop/buildPlugin.nix
 create mode 100644 pkgs/by-name/jo/joplin-desktop/joplin-plugin-backup.nix

diff --git a/pkgs/by-name/jo/joplin-desktop/buildPlugin.nix b/pkgs/by-name/jo/joplin-desktop/buildPlugin.nix
deleted file mode 100644
index 40b2d68d036a..000000000000
--- a/pkgs/by-name/jo/joplin-desktop/buildPlugin.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  npm-lockfile-fix,
-  buildNpmPackage,
-  clang_20,
-
-  name,
-  url,
-  hash,
-  npmDepsHash,
-  patches ? [ ],
-}:
-
-buildNpmPackage {
-  inherit name npmDepsHash patches;
-
-  src = fetchzip {
-    inherit url hash;
-    postFetch = ''
-      # Add missing integrity and resolved fields
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
-    '';
-  };
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    clang_20 # clang_21 breaks keytar
-  ];
-
-  postPatch = ''
-    sed -i '/preinstall/d' package.json
-  '';
-
-  npmBuildScript = "dist";
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 -t $out publish/*.jpl
-
-    runHook postInstall
-  '';
-}
diff --git a/pkgs/by-name/jo/joplin-desktop/joplin-plugin-backup.nix b/pkgs/by-name/jo/joplin-desktop/joplin-plugin-backup.nix
new file mode 100644
index 000000000000..8ee2d3a23840
--- /dev/null
+++ b/pkgs/by-name/jo/joplin-desktop/joplin-plugin-backup.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  buildNpmPackage,
+  clang_20,
+
+  patches ? [ ],
+}:
+
+let
+  releaseData = (lib.importJSON ./release-data.json).plugins."io.github.jackgruber.backup";
+in
+
+buildNpmPackage {
+  name = "joplin-plugin-backup";
+
+  inherit (releaseData) npmDepsHash;
+  inherit patches;
+
+  src = fetchzip {
+    inherit (releaseData) url hash;
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    clang_20 # clang_21 breaks keytar
+  ];
+
+  npmBuildScript = "dist";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t $out publish/*.jpl
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 314017aa7c0a..00b9e47a73ba 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -17,32 +17,15 @@
   xcbuild,
   buildPackages,
   callPackage,
-  runCommand,
   libGL,
   clang_20,
+  jq,
 }:
 
 let
   yarn-berry = yarn-berry_4;
 
   releaseData = lib.importJSON ./release-data.json;
-
-  buildPlugin = import ./buildPlugin.nix;
-
-  getPluginPatch =
-    src: id:
-    runCommand "${id}.diff" { } ''
-      patch="${src}/packages/default-plugins/plugin-patches/${id}.diff"
-
-      if [ -f "$patch" ]; then
-        cp "$patch" "$out"
-      else
-        # create an empty patch file if it doesn't exist – can't check this from Nix code without IFD
-        touch "$out"
-      fi
-    '';
-
-  getDefaultPlugins = map (callPackage buildPlugin);
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -69,16 +52,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = releaseData.deps_hash;
   };
 
-  # allows overriding to disable building the plugins
-  defaultPlugins = getDefaultPlugins (
-    lib.mapAttrsToList (
-      id: plugin:
-      plugin
-      // {
-        patches = [ (getPluginPatch finalAttrs.src id) ];
-      }
-    ) releaseData.plugins
-  );
+  # allows overriding to disable building these plugins or add other ones
+  defaultPlugins = [
+    (callPackage ./joplin-plugin-backup.nix {
+      patches = [
+        (finalAttrs.src + "/packages/default-plugins/plugin-patches/io.github.jackgruber.backup.diff")
+      ];
+    })
+  ];
 
   buildInputs = [
     libGL
@@ -95,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     pixman
     libsecret
     makeWrapper
+    jq
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     xcbuild
@@ -119,24 +101,26 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i '/postinstall/d' package.json
     # Don't install onenote-converter subpackage deps
     sed -i '/onenote-converter/d' packages/{lib,app-desktop}/package.json
-    # Don't build the default plugins, would require networking. We build them separately.
-    sed -i "/'buildDefaultPlugins',/d" packages/app-desktop/gulpfile.ts
   '';
 
   buildPhase = ''
     runHook preBuild
 
-    # fails otherwise because it tries to set up git hooks, not needed here
-    sed -i 's/"preinstall": ".*"/"preinstall": "echo skipped preinstall"/' packages/default-plugins/node_modules/joplin-plugin-freehand-drawing/package.json
-
-    unset YARN_ENABLE_SCRIPTS
-
     for node_modules in packages/*/node_modules; do
       patchShebangs $node_modules
     done
 
+    unset YARN_ENABLE_SCRIPTS
+
     yarn config set enableInlineBuilds true
 
+    # fails otherwise because it tries to set up git hooks, not needed here
+    sed -i 's/"preinstall": ".*"/"preinstall": "echo skipped preinstall"/' packages/default-plugins/node_modules/joplin-plugin-freehand-drawing/package.json
+
+    # Don't let joplin build plugins from source, would require networking. We build them separately.
+    pluginRepositories=packages/default-plugins/pluginRepositories.json
+    jq 'with_entries(select(.value | has("package")))' <<< "$(cat $pluginRepositories)" > $pluginRepositories
+
     echo "installing yarn dependencies..."
     yarn workspaces focus \
       root \
diff --git a/pkgs/by-name/jo/joplin-desktop/release-data.json b/pkgs/by-name/jo/joplin-desktop/release-data.json
index ee435ff0cbbc..f7c232700169 100644
--- a/pkgs/by-name/jo/joplin-desktop/release-data.json
+++ b/pkgs/by-name/jo/joplin-desktop/release-data.json
@@ -5,14 +5,8 @@
     "io.github.jackgruber.backup": {
       "name": "joplin-plugin-backup",
       "url": "https://github.com/JackGruber/joplin-plugin-backup/archive/2c3da7056e7ac39c86c2051a4fdb99d9534dd0a1.tar.gz",
-      "hash": "sha256-fivuaggp8WX9aEjt+ga4Pz/Tx+JHrQWla8Ef2rpoOzs=",
-      "npmDepsHash": "sha256-xpE3YJBZu+Uv17cNLYYxQOFiZVe1tqReGYJRSAG6rYk="
-    },
-    "io.github.personalizedrefrigerator.js-draw": {
-      "name": "joplin-plugin-freehand-drawing",
-      "url": "https://github.com/personalizedrefrigerator/joplin-plugin-freehand-drawing/archive/refs/tags/v4.2.0.tar.gz",
-      "hash": "sha256-PVpwcy0uDwmOsnzmeKfFNTniePddA2rrqfufaQEi/X4=",
-      "npmDepsHash": "sha256-B1deBNProLghMTjlV6AX258YQJyr1GIjlUO8f6h1nek="
+      "hash": "sha256-rPmBg/+mJH7Fp26gVzuSGFxi1Y4MtfRT+hqppk3tHdY=",
+      "npmDepsHash": "sha256-xZJ0Oir1A6sLe0ztIyBu39Yy3D6sNrVaciOYG0k85l0="
     }
   },
   "deps_hash": "sha256-9xJmudcpUw1xmTvJD3TFrfzYEi+LupZGSzsA5zUOemI="
diff --git a/pkgs/by-name/jo/joplin-desktop/update.py b/pkgs/by-name/jo/joplin-desktop/update.py
index bd6ee3fdade7..dc48eaad6907 100755
--- a/pkgs/by-name/jo/joplin-desktop/update.py
+++ b/pkgs/by-name/jo/joplin-desktop/update.py
@@ -7,7 +7,7 @@ import shutil
 
 from pathlib import Path
 
-from plumbum.cmd import nurl, nix_build, yarn, chmod, yarn_berry_fetcher, prefetch_npm_deps, diff, git
+from plumbum.cmd import nurl, nix_build, yarn, chmod, yarn_berry_fetcher, prefetch_npm_deps, diff, git, nix
 
 HERE = Path(__file__).parent
 NIXPKGS_ROOT = git.with_cwd(HERE)["rev-parse", "--show-toplevel"]().strip()
@@ -70,44 +70,26 @@ default_plugins_dir = Path(src_dir).joinpath("packages/default-plugins")
 with default_plugins_dir.joinpath("pluginRepositories.json").open() as fd:
     plugin_repositories = json.load(fd)
 
-with default_plugins_dir.joinpath("package.json").open() as fd:
-    plugins_packagejson = json.load(fd)
-
 release["plugins"] = dict()
 
 for key, value in plugin_repositories.items():
+    if "package" in value:
+        print("skipping npm-packaged plugin", key)
+        continue
+
     print(key)
 
     plugin = {
-        "name": "",
-        "url": "",
-        "hash": "",
-        "npmDepsHash": "",
+        "name": value["cloneUrl"].split("/")[-1].removesuffix(".git"),
+        "url": f"{value["cloneUrl"].removesuffix('.git')}/archive/{value["commit"]}.tar.gz",
     }
 
-    plugin["name"] = value["cloneUrl"].split("/")[-1].removesuffix(".git")
+    fetched_src = json.loads(
+        nix["store", "prefetch-file", "--json", "--unpack", plugin["url"]]()
+    )
+    plugin["hash"] = fetched_src["hash"]
 
-    if "package" in value:
-        ref = "refs/tags/v" + plugins_packagejson["devDependencies"][value["package"]]
-    else:
-        ref = value["commit"]
-
-    plugin["url"] = f"{value["cloneUrl"].removesuffix('.git')}/archive/{ref}.tar.gz"
-
-    plugin_src = lambda plugin : f"((import {NIXPKGS_ROOT}/. {{}}).callPackage ./buildPlugin.nix {dict_to_argstr(plugin)}).src"
-
-    plugin["hash"] = nurl.with_cwd(HERE)[
-        "-e",
-        plugin_src(plugin)
-    ]().strip()
-    print(plugin["hash"])
-
-    plugin_src = nix_build.with_cwd(HERE)[
-        "--no-out-link",
-        "-E",
-        plugin_src(plugin)
-    ]().strip()
-    plugin["npmDepsHash"] = prefetch_npm_deps(Path(plugin_src).joinpath("package-lock.json")).strip()
+    plugin["npmDepsHash"] = prefetch_npm_deps(Path(fetched_src["storePath"]).joinpath("package-lock.json")).strip()
 
     release["plugins"][key] = plugin
 
