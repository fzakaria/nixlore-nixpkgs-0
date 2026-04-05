From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDartApplication: refactor
Date: Sun, 05 Apr 2026 22:46:30 +0000
Message-ID: <507093.patch.92a56e8ecb48@nixpkgs.nixlore.dev>
In-Reply-To: <507093@nixpkgs.nixlore.dev>
References: <507093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507093/commits/92a56e8ecb481eda3495763d268aaa31600e48fe
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/build-dart-application/default.nix   |  73 ++++++-----
 .../build-dart-application/generators.nix     |  99 --------------
 .../hooks/dart-build-hook.sh                  |   4 +-
 .../hooks/dart-config-hook.sh                 |  11 +-
 .../hooks/dart-install-hook.sh                |   6 +-
 .../build-dart-application/hooks/default.nix  |  20 +--
 .../build-dart-application/package-config.py  |  88 +++++++++++++
 .../build-dart-application/package-graph.py   |  55 ++++++++
 .../workspace-package-config.py               |  42 ------
 pkgs/build-support/dart/pub2nix/default.nix   |   1 -
 .../dart/pub2nix/package-config.nix           |  76 -----------
 .../dart/pub2nix/package-graph.py             |  54 --------
 .../dart/pub2nix/pubspec-lock.nix             | 121 +++++++++---------
 .../build-flutter-application.nix             |  31 ++---
 14 files changed, 276 insertions(+), 405 deletions(-)
 delete mode 100644 pkgs/build-support/dart/build-dart-application/generators.nix
 create mode 100644 pkgs/build-support/dart/build-dart-application/package-config.py
 create mode 100644 pkgs/build-support/dart/build-dart-application/package-graph.py
 delete mode 100644 pkgs/build-support/dart/build-dart-application/workspace-package-config.py
 delete mode 100644 pkgs/build-support/dart/pub2nix/package-config.nix
 delete mode 100644 pkgs/build-support/dart/pub2nix/package-graph.py

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index 0a94d4e276aa..296be878c18d 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -11,7 +11,7 @@
   nodejs,
   darwin,
   jq,
-  yq,
+  yq-go,
 }:
 
 lib.extendMkDerivation {
@@ -28,14 +28,15 @@ lib.extendMkDerivation {
     finalAttrs:
     args@{
       src,
-      sourceRoot ? "source",
-      packageRoot ? (lib.removePrefix "/" (lib.removePrefix "source" sourceRoot)),
+      sourceRoot ? src.name,
+      packageRoot ? (
+        (p: if p == "" then "." else p) (lib.removePrefix "/" (lib.removePrefix src.name sourceRoot))
+      ),
       gitHashes ? { },
       sdkSourceBuilders ? { },
       customSourceBuilders ? { },
 
       sdkSetupScript ? "",
-      extraPackageConfigSetup ? "",
 
       # Output type to produce. Can be any kind supported by dart
       # https://dart.dev/tools/dart-compile#types-of-output
@@ -55,11 +56,11 @@ lib.extendMkDerivation {
       # Set to null to disable wrapping.
       dartRuntimeCommand ?
         if dartOutputType == "aot-snapshot" then
-          "${dart}/bin/dartaotruntime"
+          (lib.getExe' dart "dartaotruntime")
         else if (dartOutputType == "jit-snapshot" || dartOutputType == "kernel") then
-          "${dart}/bin/dart"
+          (lib.getExe dart)
         else if dartOutputType == "js" then
-          "${nodejs}/bin/node"
+          (lib.getExe nodejs)
         else
           null,
 
@@ -75,15 +76,12 @@ lib.extendMkDerivation {
             "The pubspec.lock file could not be found!";
           lib.importJSON (
             runCommand "${lib.getName args}-pubspec-lock-json" {
-              nativeBuildInputs = [ yq ];
-            } ''yq . '${autoPubspecLock}' > "$out"''
+              nativeBuildInputs = [ yq-go ];
+            } ''yq eval --output-format=json --prettyPrint '${autoPubspecLock}' > "$out"''
           ),
       ...
     }:
     let
-      generators = callPackage ./generators.nix { inherit dart; } { buildDrvArgs = args; };
-
-      pubspecLockFile = builtins.toJSON pubspecLock;
       pubspecLockData = pub2nix.readPubspecLock {
         inherit
           src
@@ -99,7 +97,7 @@ lib.extendMkDerivation {
             runCommand "dart-sdk-${name}" { passthru.packageRoot = "."; } ''
               for path in '${dart}/pkg/${name}'; do
                 if [ -d "$path" ]; then
-                  ln -s "$path" "$out"
+                  ln --symbolic "$path" "$out"
                   break
                 fi
               done
@@ -112,25 +110,6 @@ lib.extendMkDerivation {
         }
         // sdkSourceBuilders;
       };
-      packageConfig = generators.linkPackageConfig {
-        inherit pubspecLock;
-        packageConfig = pub2nix.generatePackageConfig {
-          pname = if args.pname != null then "${args.pname}-${args.version}" else null;
-
-          dependencies =
-            # Ideally, we'd only include the main dependencies and their transitive
-            # dependencies.
-            #
-            # The pubspec.lock file does not contain information about where
-            # transitive dependencies come from, though, and it would be weird to
-            # include the transitive dependencies of dev and override dependencies
-            # without including the dev and override dependencies themselves.
-            builtins.concatLists (builtins.attrValues pubspecLockData.dependencies);
-
-          inherit (pubspecLockData) dependencySources;
-        };
-        extraSetupCommands = extraPackageConfigSetup;
-      };
 
       inherit (dartHooks.override { inherit dart; })
         dartConfigHook
@@ -152,8 +131,6 @@ lib.extendMkDerivation {
     ])
     // {
       inherit
-        pubspecLockFile
-        packageConfig
         sdkSetupScript
         dartCompileCommand
         dartOutputType
@@ -190,9 +167,31 @@ lib.extendMkDerivation {
         ++ lib.optionals stdenv.hostPlatform.isDarwin [
           darwin.sigtool
         ]
-        ++
-          # Ensure that we inherit the propagated build inputs from the dependencies.
-          builtins.attrValues pubspecLockData.dependencySources;
+        ++ (lib.filter (d: d ? setupHook || d ? propagatedBuildInputs) (
+          lib.attrValues pubspecLockData.dependencySources
+        ));
+
+      env = (args.env or { }) // {
+        pubDeps = writeText "pub-dependencies.json" (
+          builtins.toJSON (
+            lib.genAttrs
+              (
+                # Ideally, we'd only include the main dependencies and their transitive
+                # dependencies.
+                #
+                # The pubspec.lock file does not contain information about where
+                # transitive dependencies come from, though, and it would be weird to
+                # include the transitive dependencies of dev and override dependencies
+                # without including the dev and override dependencies themselves.
+                builtins.concatLists (builtins.attrValues pubspecLockData.dependencies)
+              )
+              (dependency: {
+                src = "${pubspecLockData.dependencySources.${dependency}}";
+                inherit (pubspecLockData.dependencySources.${dependency}) packageRoot;
+              })
+          )
+        );
+      };
 
       # When stripping, it seems some ELF information is lost and the dart VM cli
       # runs instead of the expected program. Don't strip if it's an exe output.
diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
deleted file mode 100644
index 409de4cb5d4f..000000000000
--- a/pkgs/build-support/dart/build-dart-application/generators.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  dart,
-  dartHooks,
-  jq,
-  yq,
-  cacert,
-}:
-
-{
-  # Arguments used in the derivation that builds the Dart package.
-  # Passing these is recommended to ensure that the same steps are made to
-  # prepare the sources in both this derivation and the one that builds the Dart
-  # package.
-  buildDrvArgs ? { },
-  ...
-}@args:
-
-# This is a derivation and setup hook that can be used to fetch dependencies for Dart projects.
-# It is designed to be placed in the nativeBuildInputs of a derivation that builds a Dart package.
-# Providing the buildDrvArgs argument is highly recommended.
-let
-  buildDrvInheritArgNames = [
-    "name"
-    "pname"
-    "version"
-    "src"
-    "sourceRoot"
-    "setSourceRoot"
-    "preUnpack"
-    "unpackPhase"
-    "unpackCmd"
-    "postUnpack"
-    "prePatch"
-    "patchPhase"
-    "patches"
-    "patchFlags"
-    "postPatch"
-  ];
-
-  buildDrvInheritArgs = builtins.foldl' (
-    attrs: arg: if buildDrvArgs ? ${arg} then attrs // { ${arg} = buildDrvArgs.${arg}; } else attrs
-  ) { } buildDrvInheritArgNames;
-
-  drvArgs = buildDrvInheritArgs // (removeAttrs args [ "buildDrvArgs" ]);
-  name = (if drvArgs ? name then drvArgs.name else "${drvArgs.pname}-${drvArgs.version}");
-
-  # Adds the root package to a dependency package_config.json file from pub2nix.
-  linkPackageConfig =
-    {
-      pubspecLock,
-      packageConfig,
-      extraSetupCommands ? "",
-    }:
-    stdenvNoCC.mkDerivation (
-      drvArgs
-      // {
-        name = "${name}-package-config-with-root.json";
-
-        nativeBuildInputs =
-          drvArgs.nativeBuildInputs or [ ]
-          ++ args.nativeBuildInputs or [ ]
-          ++ [
-            jq
-            yq
-          ];
-
-        dontBuild = true;
-
-        installPhase =
-          let
-            m = builtins.match "^[[:space:]]*(\\^|>=|>)?[[:space:]]*([0-9]+\\.[0-9]+)\\.[0-9]+.*$" pubspecLock.sdks.dart;
-            languageVersion =
-              if m != null then
-                (builtins.elemAt m 1)
-              else if pubspecLock.sdks.dart == "any" then
-                "null"
-              else
-                # https://github.com/dart-lang/pub/blob/15b96589066884300a30bdc356566f3398794857/lib/src/language_version.dart#L109
-                "2.7";
-          in
-          ''
-            runHook preInstall
-
-            packageName="$(yq --raw-output .name pubspec.yaml)"
-            jq --arg name "$packageName" --arg languageVersion ${languageVersion} '.packages |= . + [{ name: $name, rootUri: "../", packageUri: "lib/", languageVersion: (if $languageVersion == "null" then null else $languageVersion end) }]' '${packageConfig}' > "$out"
-            ${extraSetupCommands}
-
-            runHook postInstall
-          '';
-      }
-    );
-in
-{
-  inherit
-    linkPackageConfig
-    ;
-}
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-build-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-build-hook.sh
index 23ebfbd6e66e..586e9957fcef 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/dart-build-hook.sh
+++ b/pkgs/build-support/dart/build-dart-application/hooks/dart-build-hook.sh
@@ -3,12 +3,12 @@
 # Outputs line-separated "${dest}\t${source}"
 _getDartEntryPoints() {
     if [ -n "$dartEntryPoints" ]; then
-        @jq@ -r '(to_entries | map(.key + "\t" + .value) | join("\n"))' "$dartEntryPoints"
+        @jq@ --raw-output '(to_entries | map(.key + "\t" + .value) | join("\n"))' "$dartEntryPoints"
     else
         # The pubspec executables section follows the pattern:
         # <output-bin-name>: [source-file-name]
         # Where source-file-name defaults to output-bin-name if omited
-        @yq@ -r '(.executables | to_entries | map("bin/" + .key + "\t" + "bin/" + (.value // .key) + ".dart") | join("\n"))' pubspec.yaml
+        @yq@ '(.executables // {}) | to_entries | .[] | "bin/" + .key + "	" + "bin/" + (.value // .key) + ".dart"' pubspec.yaml
     fi
 }
 
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-config-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-config-hook.sh
index 80fef886e122..334b702e7a9b 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/dart-config-hook.sh
+++ b/pkgs/build-support/dart/build-dart-application/hooks/dart-config-hook.sh
@@ -7,12 +7,9 @@ dartConfigHook() {
     eval "$sdkSetupScript"
 
     echo "Installing dependencies"
-    mkdir -p .dart_tool
-    cp "$packageConfig" .dart_tool/package_config.json
-    chmod u+w .dart_tool/package_config.json
-    @python3@ @workspacePackageConfigScript@
-    chmod u-w .dart_tool/package_config.json
-    @python3@ @packageGraphScript@ > .dart_tool/package_graph.json
+    mkdir --parents .dart_tool
+    @python3@ @packageConfigScript@
+    @python3@ @packageGraphScript@
 
     packagePath() {
         jq --raw-output --arg name "$1" '.packages.[] | select(.name == $name) .rootUri | sub("file://"; "")' .dart_tool/package_config.json
@@ -64,7 +61,7 @@ dartConfigHook() {
           shift
         fi
 
-        fileName="$(@yq@ --raw-output --arg name "$executableName" '.executables.[$name] // $name' "$(packagePath "$name")/pubspec.yaml")"
+        fileName="$(executableName="$executableName" @yq@ '.executables.[env(executableName)] // env(executableName)' "$(packagePath "$name")/pubspec.yaml")"
         packageRunCustom "$name" "$fileName" -- "$@"
     }
 
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh
index 349a0dfdef0e..731d40c5df29 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh
+++ b/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh
@@ -6,7 +6,7 @@ dartInstallHook() {
     runHook preInstall
 
     # Install snapshots and executables.
-    mkdir -p "$out"
+    mkdir --parents "$out"
     while IFS=$'\t' read -ra target; do
         dest="${target[0]}"
         # Wrap with runtime command, if it's defined
@@ -15,7 +15,7 @@ dartInstallHook() {
             makeWrapper "$dartRuntimeCommand" "$out/$dest" \
                 --add-flags "$out/share/$dest"
         else
-            install -Dm755 "$dest" "$out/$dest"
+            install -D --mode=0755 "$dest" "$out/$dest"
         fi
     done < <(_getDartEntryPoints)
 
@@ -28,7 +28,7 @@ dartInstallCacheHook() {
     echo "Executing dartInstallCacheHook"
 
     # Install the package_config.json file.
-    mkdir -p "$pubcache"
+    mkdir --parents "$pubcache"
     cp .dart_tool/package_config.json "$pubcache/package_config.json"
 
     echo "Finished dartInstallCacheHook"
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/default.nix b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
index a22db27f4d97..347f2f76897a 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
@@ -2,7 +2,7 @@
   lib,
   makeSetupHook,
   dart,
-  yq,
+  yq-go,
   jq,
   python3,
 }:
@@ -10,16 +10,20 @@
 {
   dartConfigHook = makeSetupHook {
     name = "dart-config-hook";
-    substitutions.yq = "${yq}/bin/yq";
-    substitutions.jq = "${jq}/bin/jq";
-    substitutions.python3 = lib.getExe (python3.withPackages (ps: with ps; [ pyyaml ]));
-    substitutions.packageGraphScript = ../../pub2nix/package-graph.py;
-    substitutions.workspacePackageConfigScript = ../workspace-package-config.py;
+    substitutions = {
+      yq = lib.getExe yq-go;
+      jq = lib.getExe jq;
+      python3 = lib.getExe (python3.withPackages (ps: with ps; [ pyyaml ]));
+      packageGraphScript = ../package-graph.py;
+      packageConfigScript = ../package-config.py;
+    };
   } ./dart-config-hook.sh;
   dartBuildHook = makeSetupHook {
     name = "dart-build-hook";
-    substitutions.yq = "${yq}/bin/yq";
-    substitutions.jq = "${jq}/bin/jq";
+    substitutions = {
+      yq = lib.getExe yq-go;
+      jq = lib.getExe jq;
+    };
   } ./dart-build-hook.sh;
   dartInstallHook = makeSetupHook {
     name = "dart-install-hook";
diff --git a/pkgs/build-support/dart/build-dart-application/package-config.py b/pkgs/build-support/dart/build-dart-application/package-config.py
new file mode 100644
index 000000000000..9a85524b3a22
--- /dev/null
+++ b/pkgs/build-support/dart/build-dart-application/package-config.py
@@ -0,0 +1,88 @@
+import json
+import os
+import re
+import sys
+from pathlib import Path
+
+import yaml
+
+SDK_CONSTRAINT_RE = re.compile(r"^[ \t]*(\^|>=|>)?[ \t]*([0-9]+\.[0-9]+)\.[0-9]+.*$")
+
+
+def get_language_version(pubspec: dict) -> str | None:
+    env = pubspec.get("environment") or {}
+    sdk_constraint = str(env.get("sdk", "")).strip()
+    if not sdk_constraint:
+        return "2.7"
+    m = SDK_CONSTRAINT_RE.match(sdk_constraint)
+    if m:
+        return m.group(2)
+    if sdk_constraint == "any":
+        return None
+    return "2.7"
+
+
+def main() -> None:
+    pub_deps_file = os.environ.get("pubDeps")
+    if not pub_deps_file:
+        sys.exit("Error: Missing pubDeps environment variable.")
+    with Path(pub_deps_file).open("r", encoding="utf-8") as f:
+        pub_deps = json.load(f)
+    packages = {}
+    for name, details in pub_deps.items():
+        src = details.get("src")
+        package_root = details.get("packageRoot", ".")
+        base_path = Path(src) / package_root
+        pubspec_path = base_path / "pubspec.yaml"
+        if not pubspec_path.exists():
+            sys.exit(
+                f"Error: pubspec.yaml not found for package '{name}' at {pubspec_path}"
+            )
+        with pubspec_path.open("r", encoding="utf-8") as f:
+            pubspec = yaml.load(f, Loader=yaml.CSafeLoader)
+        packages[name] = {
+            "name": name,
+            "rootUri": base_path.resolve().as_uri(),
+            "packageUri": "lib/",
+            "languageVersion": get_language_version(pubspec),
+        }
+    main_pubspec_path = Path("pubspec.yaml")
+    if not main_pubspec_path.exists():
+        sys.exit("Error: Main pubspec.yaml not found.")
+    with main_pubspec_path.open("r", encoding="utf-8") as f:
+        main_pubspec = yaml.load(f, Loader=yaml.CSafeLoader)
+    for package_path in main_pubspec.get("workspace", []):
+        ws_pubspec_path = Path(package_path) / "pubspec.yaml"
+        if not ws_pubspec_path.exists():
+            sys.exit(f"Error: pubspec.yaml not found at {pubspec_path}")
+        with ws_pubspec_path.open("r", encoding="utf-8") as f:
+            ws_pubspec = yaml.load(f, Loader=yaml.CSafeLoader)
+        ws_name = ws_pubspec.get("name")
+        if ws_name and ws_name not in packages:
+            packages[ws_name] = {
+                "name": ws_name,
+                "rootUri": Path(package_path).resolve().as_uri(),
+                "packageUri": "lib/",
+                "languageVersion": get_language_version(ws_pubspec),
+            }
+    main_name = main_pubspec.get("name")
+    if main_name and main_name not in packages:
+        packages[main_name] = {
+            "name": main_name,
+            "rootUri": "../",
+            "packageUri": "lib/",
+            "languageVersion": get_language_version(main_pubspec),
+        }
+    package_config = {
+        "configVersion": 2,
+        "generator": "nixpkgs",
+        "packages": list(packages.values()),
+    }
+    out_dir = Path(".dart_tool")
+    out_dir.mkdir(parents=True, exist_ok=True)
+    with (out_dir / "package_config.json").open("w", encoding="utf-8") as f:
+        json.dump(package_config, f, sort_keys=True, indent=4)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/build-support/dart/build-dart-application/package-graph.py b/pkgs/build-support/dart/build-dart-application/package-graph.py
new file mode 100644
index 000000000000..0eb5303d44cc
--- /dev/null
+++ b/pkgs/build-support/dart/build-dart-application/package-graph.py
@@ -0,0 +1,55 @@
+"""https://github.com/dart-lang/pub/issues/4522
+This script generates a package_graph.json file.
+"""
+
+import json
+from pathlib import Path
+from urllib.parse import unquote, urlparse
+
+import yaml
+
+
+def get_package(pubspec_path: Path, dev_dependencies: bool = False):
+    with pubspec_path.open("r", encoding="utf-8") as f:
+        pubspec = yaml.load(f, Loader=yaml.CSafeLoader)
+    package = {
+        "name": pubspec["name"],
+        "version": pubspec.get("version") or "0.0.0",
+        "dependencies": list(pubspec.get("dependencies") or {}),
+    }
+    if dev_dependencies:
+        package["devDependencies"] = list(pubspec.get("dev_dependencies") or {})
+    return package
+
+
+def main() -> None:
+    package_config_file_path = Path(".dart_tool/package_config.json")
+    with package_config_file_path.open("r", encoding="utf-8") as f:
+        package_config = json.load(f)
+    package_graph = []
+    root_package = get_package(Path("pubspec.yaml"), dev_dependencies=True)
+    for data in package_config.get("packages", []):
+        if data["name"] == root_package["name"] or data["rootUri"] == "flutter_gen":
+            continue
+        package_graph.append(
+            get_package(Path(unquote(urlparse(data["rootUri"]).path)) / "pubspec.yaml")
+        )
+    package_graph.append(root_package)
+    out_dir = Path(".dart_tool")
+    out_dir.mkdir(parents=True, exist_ok=True)
+    with (out_dir / "package_graph.json").open("w", encoding="utf-8") as f:
+        json.dump(
+            {
+                "roots": [root_package["name"]],
+                "packages": package_graph,
+                "configVersion": 1,
+            },
+            f,
+            sort_keys=True,
+            indent=2,
+            ensure_ascii=False,
+        )
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/build-support/dart/build-dart-application/workspace-package-config.py b/pkgs/build-support/dart/build-dart-application/workspace-package-config.py
deleted file mode 100644
index 7d7d00988f9a..000000000000
--- a/pkgs/build-support/dart/build-dart-application/workspace-package-config.py
+++ /dev/null
@@ -1,42 +0,0 @@
-import json
-import re
-from pathlib import Path
-
-import yaml
-
-
-def main() -> None:
-    with Path("pubspec.yaml").open("r", encoding="utf-8") as f:
-        pubspec = yaml.load(f, Loader=yaml.CSafeLoader)
-    if not pubspec.get("workspace"):
-        return
-    with Path(".dart_tool/package_config.json").open("r", encoding="utf-8") as f:
-        package_config = json.load(f)
-    for package_path in pubspec.get("workspace", []):
-        with (Path(package_path) / "pubspec.yaml").open("r", encoding="utf-8") as f:
-            package_pubspec = yaml.load(f, Loader=yaml.CSafeLoader)
-        m = re.match(
-            r"^[ \t]*(\^|>=|>)?[ \t]*([0-9]+\.[0-9]+)\.[0-9]+.*$",
-            package_pubspec.get("environment", {}).get("sdk", ""),
-        )
-        if m:
-            languageVersion = m.group(2)
-        elif package_pubspec.get("environment", {}).get("sdk") == "any":
-            languageVersion = "null"
-        else:
-            languageVersion = "2.7"
-        if not any(
-            pkg["name"] == package_pubspec["name"] for pkg in package_config["packages"]
-        ):
-            package_config["packages"].append({
-                "name": package_pubspec["name"],
-                "rootUri": Path(package_path).resolve().as_uri(),
-                "packageUri": "lib/",
-                "languageVersion": languageVersion,
-            })
-    with Path(".dart_tool/package_config.json").open("w", encoding="utf-8") as f:
-        json.dump(package_config, f, sort_keys=True, indent=4)
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/build-support/dart/pub2nix/default.nix b/pkgs/build-support/dart/pub2nix/default.nix
index ace2cc5a1e0c..01663e7b981c 100644
--- a/pkgs/build-support/dart/pub2nix/default.nix
+++ b/pkgs/build-support/dart/pub2nix/default.nix
@@ -2,5 +2,4 @@
 
 {
   readPubspecLock = callPackage ./pubspec-lock.nix { };
-  generatePackageConfig = callPackage ./package-config.nix { };
 }
diff --git a/pkgs/build-support/dart/pub2nix/package-config.nix b/pkgs/build-support/dart/pub2nix/package-config.nix
deleted file mode 100644
index b38917f97eb6..000000000000
--- a/pkgs/build-support/dart/pub2nix/package-config.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  runCommand,
-  jq,
-  yq,
-}:
-
-{
-  pname ? null,
-
-  # A list of dependency package names.
-  dependencies,
-
-  # An attribute set of package names to sources.
-  dependencySources,
-}:
-
-let
-  packages = lib.genAttrs dependencies (dependency: rec {
-    src = dependencySources.${dependency};
-    inherit (src) packageRoot;
-  });
-in
-(runCommand "${lib.optionalString (pname != null) "${pname}-"}package-config.json" {
-  inherit packages;
-
-  nativeBuildInputs = [
-    jq
-    yq
-  ];
-
-  __structuredAttrs = true;
-})
-  ''
-    declare -A packageSources
-    declare -A packageRoots
-    while IFS=',' read -r name src packageRoot; do
-      packageSources["$name"]="$src"
-      packageRoots["$name"]="$packageRoot"
-    done < <(jq -r '.packages | to_entries | map("\(.key),\(.value.src),\(.value.packageRoot)") | .[]' "$NIX_ATTRS_JSON_FILE")
-
-    for package in "''${!packageSources[@]}"; do
-      pubspec="$(realpath --logical "''${packageSources["$package"]}/''${packageRoots["$package"]}/pubspec.yaml")"
-
-      if [ ! -e "$pubspec" ]; then
-        echo >&2 "The package sources for $package are missing. Is the following path inside the source derivation?"
-        echo >&2 "Source path: $pubspec"
-        exit 1
-      fi
-
-      languageConstraint="$(yq -r .environment.sdk "$pubspec")"
-      if [[ "$languageConstraint" =~ ^[[:space:]]*(\^|>=|>)?[[:space:]]*([[:digit:]]+\.[[:digit:]]+)\.[[:digit:]]+.*$ ]]; then
-        languageVersionJson="\"''${BASH_REMATCH[2]}\""
-      elif [ "$languageConstraint" = 'any' ]; then
-        languageVersionJson='null'
-      else
-        # https://github.com/dart-lang/pub/blob/68dc2f547d0a264955c1fa551fa0a0e158046494/lib/src/language_version.dart#L106C35-L106C35
-        languageVersionJson='"2.7"'
-      fi
-
-      jq --null-input \
-        --arg name "$package" \
-        --arg path "''${packageSources["$package"]}/''${packageRoots["$package"]}" \
-        --argjson languageVersion "$languageVersionJson" \
-        '{
-          name: $name,
-          rootUri: "file://\($path)",
-          packageUri: "lib/",
-          languageVersion: $languageVersion,
-        }'
-    done | jq > "$out" --slurp '{
-      configVersion: 2,
-      generator: "nixpkgs",
-      packages: .,
-    }'
-  ''
diff --git a/pkgs/build-support/dart/pub2nix/package-graph.py b/pkgs/build-support/dart/pub2nix/package-graph.py
deleted file mode 100644
index c9b962837239..000000000000
--- a/pkgs/build-support/dart/pub2nix/package-graph.py
+++ /dev/null
@@ -1,54 +0,0 @@
-"""
-https://github.com/dart-lang/pub/issues/4522
-This script generates a package_graph.json file.
-"""
-
-import json
-import os
-from pathlib import Path
-from urllib.parse import unquote, urlparse
-
-import yaml
-
-
-def get_package(pubspec_path: Path, dev_dependencies: bool = False):
-    with pubspec_path.open("r", encoding="utf-8") as f:
-        pubspec = yaml.load(f, Loader=yaml.CSafeLoader)
-    package = {
-        "name": pubspec["name"],
-        "version": pubspec.get("version") or "0.0.0",
-        "dependencies": list(pubspec.get("dependencies") or {}),
-    }
-    if dev_dependencies:
-        package["devDependencies"] = list(pubspec.get("dev_dependencies") or {})
-    return package
-
-
-def main() -> None:
-    package_config_file_path = Path(".dart_tool/package_config.json")
-    with package_config_file_path.open("r", encoding="utf-8") as f:
-        package_config = json.load(f)
-    package_graph = []
-    root_package = get_package(Path("pubspec.yaml"), dev_dependencies=True)
-    for data in package_config.get("packages", []):
-        if data["name"] == root_package["name"] or data["rootUri"] == "flutter_gen":
-            continue
-        package_graph.append(
-            get_package(Path(unquote(urlparse(data["rootUri"]).path)) / "pubspec.yaml")
-        )
-    package_graph.append(root_package)
-    print(
-        json.dumps(
-            {
-                "roots": [root_package["name"]],
-                "packages": package_graph,
-                "configVersion": 1,
-            },
-            indent=2,
-            ensure_ascii=False,
-        )
-    )
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
index 456236e18e5e..9572f63084ed 100644
--- a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
+++ b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
@@ -44,15 +44,9 @@ let
     "transitive" = "transitive";
   };
 
-  dependencies = lib.foldlAttrs (
-    dependencies: name: details:
-    dependencies
-    // {
-      ${dependencyTypes.${details.dependency}} =
-        dependencies.${dependencyTypes.${details.dependency}}
-        ++ [ name ];
-    }
-  ) (lib.genAttrs (builtins.attrValues dependencyTypes) (dependencyType: [ ])) pubspecLock.packages;
+  dependencies = lib.groupBy (name: dependencyTypes.${pubspecLock.packages.${name}.dependency}) (
+    builtins.attrNames pubspecLock.packages
+  );
 
   # fetchTarball fails with "tarball contains an unexpected number of top-level files". This is a workaround.
   # https://discourse.nixos.org/t/fetchtarball-with-multiple-top-level-directories-fails/20556
@@ -66,8 +60,8 @@ let
       };
     in
     runCommand "pub-${name}-${details.version}" { passthru.packageRoot = "."; } ''
-      mkdir -p "$out"
-      tar xf '${archive}' -C "$out"
+      mkdir --parents "$out"
+      tar --extract --file='${archive}' --directory="$out"
     '';
 
   mkGitDependencySource =
@@ -80,39 +74,27 @@ let
         gitHashes.${name}
           or (throw "A Git hash is required for ${name}! Set to an empty string to obtain it.");
     }).overrideAttrs
-      (
-        {
-          passthru ? { },
-          ...
-        }:
-        {
-          passthru = passthru // {
-            packageRoot = details.description.path;
-          };
-        }
-      );
+      (oldAttrs: {
+        passthru = (oldAttrs.passthru or { }) // {
+          packageRoot = details.description.path;
+        };
+      });
 
   mkPathDependencySource =
     name: details:
     assert lib.assertMsg details.description.relative
-      "Only relative paths are supported - ${name} has an absolue path!";
+      "Only relative paths are supported - ${name} has an absolute path!";
     (
       if lib.isDerivation src then
         src
       else
-        (runCommand "pub-${name}-${details.version}" { } ''cp -r '${src}' "$out"'')
+        (runCommand "pub-${name}-${details.version}" { } ''ln --symbolic ${lib.escapeShellArg src} "$out"'')
     ).overrideAttrs
-      (
-        {
-          passthru ? { },
-          ...
-        }:
-        {
-          passthru = passthru // {
-            packageRoot = "${packageRoot}/${details.description.path}";
-          };
-        }
-      );
+      (oldAttrs: {
+        passthru = (oldAttrs.passthru or { }) // {
+          packageRoot = "${packageRoot}/${details.description.path}";
+        };
+      });
 
   mkSdkDependencySource =
     name: details:
@@ -123,14 +105,11 @@ let
 
   addDependencySourceUtils =
     dependencySource: details:
-    dependencySource.overrideAttrs (
-      { passthru, ... }:
-      {
-        passthru = passthru // {
-          inherit (details) version;
-        };
-      }
-    );
+    dependencySource.overrideAttrs (oldAttrs: {
+      passthru = (oldAttrs.passthru or { }) // {
+        inherit (details) version;
+      };
+    });
 
   sourceBuilders =
     callPackage ../../../development/compilers/dart/package-source-builders { } // customSourceBuilders;
@@ -138,25 +117,45 @@ let
   dependencySources = lib.filterAttrs (name: src: src != null) (
     builtins.mapAttrs (
       name: details:
-      (sourceBuilders.${name} or ({ src, ... }: src)) {
-        inherit (details) version source;
-        src = (
-          (addDependencySourceUtils (
-            (
-              {
-                "hosted" = mkHostedDependencySource;
-                "git" = mkGitDependencySource;
-                "path" = mkPathDependencySource;
-                "sdk" = mkSdkDependencySource;
-              }
-              .${details.source}
-              name
-            )
-              details
-          ))
+      if
+        (
+          details.source == "path"
+          && details.description.relative
+          && (
+            (lib.foldl' (
+              d: p:
+              if d < 0 then
+                d
+              else if p == ".." then
+                d - 1
+              else if p == "." || p == "" then
+                d
+              else
+                d + 1
+            ) 0 (lib.splitString "/" ((lib.removeSuffix "/" packageRoot) + "/" + details.description.path))) < 0
+          )
+        )
+      then
+        {
+          outPath = details.description.path;
+          __toString = self: self.outPath;
+          packageRoot = ".";
+        }
+      else
+        (sourceBuilders.${name} or ({ src, ... }: src)) {
+          inherit (details) version source;
+          src = addDependencySourceUtils (
+            {
+              "hosted" = mkHostedDependencySource;
+              "git" = mkGitDependencySource;
+              "path" = mkPathDependencySource;
+              "sdk" = mkSdkDependencySource;
+            }
+            .${details.source}
+            name
             details
-        );
-      }
+          ) details;
+        }
     ) pubspecLock.packages
   );
 in
diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index 94cf1f9fbd33..58596bcd262c 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -89,7 +89,6 @@ lib.extendMkDerivation {
           }/bin/dart"
 
           export HOME="$NIX_BUILD_TOP"
-          # flutter config --no-analytics &>/dev/null # mute first-run
           flutter config --enable-linux-desktop >/dev/null
         '';
 
@@ -131,21 +130,23 @@ lib.extendMkDerivation {
         };
 
         # https://github.com/flutter/flutter/blob/edada7c56edf4a183c1735310e123c7f923584f1/packages/flutter_tools/lib/src/dart/pub.dart#L804
-        extraPackageConfigSetup = lib.optionalString (lib.versionOlder flutter.version "3.34.0") ''
-          if [ "$("${lib.getExe buildPackages.yq}" '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
-            if ! "${lib.getExe buildPackages.jq}" -e '.packages[] | select(.name == "flutter_gen")' "$out" >/dev/null 2>&1; then
-              export TEMP_PACKAGES=$(mktemp)
-              "${lib.getExe buildPackages.jq}" '.packages |= . + [{
-                name: "flutter_gen",
-                rootUri: "flutter_gen",
-                languageVersion: "2.12"
-              }]' "$out" > "$TEMP_PACKAGES"
-              cp "$TEMP_PACKAGES" "$out"
-              rm "$TEMP_PACKAGES"
-              unset TEMP_PACKAGES
+        preBuild =
+          (lib.optionalString (lib.versionOlder flutter.version "3.34.0") ''
+            if [ "$("${lib.getExe buildPackages.yq-go}" '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
+              if ! "${lib.getExe buildPackages.jq}" -e '.packages[] | select(.name == "flutter_gen")' .dart_tool/package_config.json >/dev/null 2>&1; then
+                export TEMP_PACKAGES=$(mktemp)
+                "${lib.getExe buildPackages.jq}" '.packages |= . + [{
+                  name: "flutter_gen",
+                  rootUri: "flutter_gen",
+                  languageVersion: "2.12"
+                }]' .dart_tool/package_config.json > "$TEMP_PACKAGES"
+                cp "$TEMP_PACKAGES" .dart_tool/package_config.json
+                rm "$TEMP_PACKAGES"
+                unset TEMP_PACKAGES
+              fi
             fi
-          fi
-        '';
+          '')
+          + (args.preBuild or "");
       };
     in
     {
