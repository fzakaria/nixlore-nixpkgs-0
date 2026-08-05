From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wheelMetadataVersionPatchHook: init
Date: Wed, 05 Aug 2026 00:14:33 +0000
Message-ID: <549344.patch.8b158c318252@nixpkgs.nixlore.dev>
In-Reply-To: <549344@nixpkgs.nixlore.dev>
References: <549344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549344/commits/8b158c318252c8d97de3ecf3c59576b1fc3d2278
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     | 13 ++++
 .../wheel-metadata-version-patch-hook.sh      | 60 +++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 4982332e88d1..3dbd56db7e4e 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -505,6 +505,19 @@ in
     ) { }
   );
 
+  wheelMetadataVersionPatchHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "wheel-metadata-version-patch-hook.sh";
+      substitutions = {
+        inherit pythonInterpreter pythonSitePackages wheel;
+      };
+      meta = {
+        maintainers = [ lib.maintainers.dotlambda ];
+      };
+    } ./wheel-metadata-version-patch-hook.sh
+  ) { };
+
   wheelUnpackHook = callPackage (
     { makePythonHook, wheel }:
     makePythonHook {
diff --git a/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh
new file mode 100644
index 000000000000..b5bc5e3b5314
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh
@@ -0,0 +1,60 @@
+# Setup hook for patching version metadata of python packages.
+# mostly following `python-relax-deps-hook` implementation
+# shellcheck shell=bash
+
+echo "Sourcing wheel-metadata-version-patch-hook.sh"
+
+_patchMetadataVersion() {
+    local -r metadata_file="$1"
+
+    if [[ ! -f "$metadata_file" ]]; then
+        echo "Error: Metadata file not found at '$metadata_file'"
+        return 1
+    fi
+
+    if grep -q "^Version: $version" "$metadata_file"; then
+        echo "Error: The version already matches the derivation's version. Remove this hook"
+        return 1
+    fi
+
+    if grep -q "^Version:" "$metadata_file"; then
+        sed -i -E "s/^(Version:).*/\1 $version/" "$metadata_file"
+    else
+        echo "Error: No patchable version specification found"
+    fi
+}
+
+wheelMatadataVersionPatchPhase() {
+    pushd dist
+
+    local -r unpack_dir="unpacked"
+    local -r metadata_file="$unpack_dir/*/*.dist-info/METADATA"
+
+    # We generally shouldn't have multiple wheel files, but let's be safer here
+    for wheel in *".whl"; do
+
+        PYTHONPATH="@wheel@/@pythonSitePackages@:$PYTHONPATH" \
+            @pythonInterpreter@ -m wheel unpack --dest "$unpack_dir" "$wheel"
+        rm -rf "$wheel"
+
+        # Using no quotes on purpose since we need to expand the glob from `$metadata_file`
+        # shellcheck disable=SC2086
+        _patchMetadataVersion $metadata_file
+
+        if (("${NIX_DEBUG:-0}" >= 1)); then
+            echo "resulting METADATA for '$wheel':"
+            # shellcheck disable=SC2086
+            cat $metadata_file
+        fi
+
+        PYTHONPATH="@wheel@/@pythonSitePackages@:$PYTHONPATH" \
+            @pythonInterpreter@ -m wheel pack "$unpack_dir/"*
+    done
+
+    # Remove the folder since it will otherwise be in the dist output.
+    rm -rf "$unpack_dir"
+
+    popd
+}
+
+postBuild+=" wheelMatadataVersionPatchPhase"
