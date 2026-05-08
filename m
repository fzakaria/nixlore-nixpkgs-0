From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reflex: 0.9.1 -> 0.9.2
Date: Fri, 08 May 2026 01:11:54 +0000
Message-ID: <517883.patch.7980212aa7e8@nixpkgs.nixlore.dev>
In-Reply-To: <517883@nixpkgs.nixlore.dev>
References: <517883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517883/commits/7980212aa7e87f34c11ca2c24c54dac0601eec26
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.9.2

Had to expand mk_workspace.sh to acccount for packages where the dirname and package name mismatch
---
 .../python-modules/reflex/default.nix         | 16 +++++++---
 .../python-modules/reflex/mk_workspaces.sh    | 31 ++++++++++++-------
 2 files changed, 31 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 3b9cd46d0736..ab9304395e9b 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -72,7 +72,7 @@ let
     buildPythonPackage {
       inherit pname version src;
       pyproject = true;
-      sourceRoot = "${src.name}/packages/${pname}";
+      sourceRoot = workspace.sourceRoot or "${src.name}/packages/${pname}";
 
       build-system = [
         hatchling
@@ -98,14 +98,14 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "reflex";
-  version = "0.9.1";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YYy/K4AXeh9wS4Vodg3NOqwolPYHTgpP5/yWkutMsxo=";
+    hash = "sha256-HY8FaOUU2kp/39OqO+7Xpepiu/6obxTMir11jGtRAkE=";
   };
 
   build-system = [
@@ -199,12 +199,16 @@ buildPythonPackage (finalAttrs: {
     "tests/benchmarks/"
     "tests/integration/"
 
+    # unable to import agent_files (should be in docs/app/agent_files/)
+    "docs/app/tests/test_agent_files.py"
+
     # circular imports (reflex-docgen)
     "tests/units/docgen/test_class_and_component.py"
     "tests/units/docgen/test_markdown.py"
+    "docs/app/tests/test_doc_links.py"
     "docs/app/tests/test_docgen_double_eval.py"
 
-    # circular imports (reflex_site_shared)
+    # circular imports (reflex-site-shared)
     "docs/app/tests/test_routes.py"
   ];
 
@@ -257,7 +261,8 @@ buildPythonPackage (finalAttrs: {
         hatch-reflex-pyi.dependencies = [
           hatchling
         ];
-        integrations-docs.dependencies = [
+        reflex-integrations-docs.sourceRoot = "${finalAttrs.src.name}/packages/integrations-docs";
+        reflex-integrations-docs.dependencies = [
         ];
         reflex-base.dependencies = [
           packaging
@@ -394,6 +399,7 @@ buildPythonPackage (finalAttrs: {
           subPkgs.reflex-components-recharts
           subPkgs.reflex-components-sonner
           subPkgs.reflex-hosting-cli
+          subPkgs.reflex-integrations-docs
           ruff
           ruff-format
         ];
diff --git a/pkgs/development/python-modules/reflex/mk_workspaces.sh b/pkgs/development/python-modules/reflex/mk_workspaces.sh
index f162c1fcc56d..35ce78ff2246 100755
--- a/pkgs/development/python-modules/reflex/mk_workspaces.sh
+++ b/pkgs/development/python-modules/reflex/mk_workspaces.sh
@@ -1,27 +1,36 @@
 #!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p nix jq yq
+#! nix-shell --pure -i bash -p nix jq yq
 set -euo pipefail
 
 src=$(nix-build . -A python3Packages.reflex.src --no-out-link)
 # echo >&2 "src=$src"; exit 0 # DEBUG
 
-declare -a workspace_paths=( "$src"/packages/* )
-# printf >&2 "%s\n" "${workspace_paths[@]}"; exit 0 # DEBUG
+declare -A workspaces=()
+for workspace_path in "$src"/packages/*; do
+  workspace_name=$(tomlq <"$workspace_path/pyproject.toml" '.project.name' -r)
+  workspaces["$workspace_path"]="$workspace_name"
+done
+# printf >&2 "%s\n" "${!workspaces[@]}" ; exit # DEBUG
+# printf >&2 "%s\n" "${workspaces[@]}" ; exit # DEBUG
+
+workspace_names_json=$( printf '"%s"\n' "${workspaces[@]}" | jq -s '.' -c )
+# jq >&2 . <<<"$workspace_names_json"; exit # DEBUG
 
-declare -a workspaces=( "${workspace_paths[@]##*/}" )
-# printf >&2 "%s\n" "${workspaces[@]}"; exit 0 # DEBUG
+for workspace_path in $( printf '%q\n' "${!workspaces[@]}" | sort ); do
+  workspace_name="${workspaces["$workspace_path"]}"
 
-workspaces_json=$( printf '"%s"\n' "${workspaces[@]}" | jq -s '.' -c )
+  if [[ "$workspace_path" != "$src"/packages/"$workspace_name" ]]; then
+    echo "$workspace_name"'.sourceRoot = "${finalAttrs.src.name}/'"${workspace_path#"$src/"}"'";'
+  fi
 
-for workspace in "${workspaces[@]}"; do
-  echo "$workspace.dependencies = ["
-  tomlq <"$src/packages/$workspace/pyproject.toml" \
-    --argjson "workspaces" "$workspaces_json" \
+  echo "$workspace_name.dependencies = ["
+  tomlq <"$workspace_path/pyproject.toml" \
+    --argjson "workspace_names" "$workspace_names_json" \
     '.project.dependencies + (.tool.hatch.build.hooks."reflex-pyi".dependencies // [])
       | map( split("[ !><=]"; null)[0] ) # remove ">= 1.2.3"
       | map( gsub("_"; "-") )            # normalize attrpath/pname
       | unique[]
-      | if (. as $dep | $workspaces|index($dep) != null) then
+      | if (. as $dep | $workspace_names|index($dep) != null) then
           "  subPkgs.\(.)"
         elif . == "reflex" then
           "  finalAttrs.finalPackage # reflex"
