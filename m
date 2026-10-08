From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pypdfium2: update ctypesgen with releases
Date: Thu, 08 Oct 2026 23:04:11 +0000
Message-ID: <571912.patch.6c1afaf3b102@nixpkgs.nixlore.dev>
In-Reply-To: <571912@nixpkgs.nixlore.dev>
References: <571912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571912/commits/6c1afaf3b1028c953d90becd3c78fbb956ce24b6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6.1-Sol medium
---
 .../python-modules/pypdfium2/default.nix      | 31 ++++++++++--
 .../python-modules/pypdfium2/update.sh        | 50 +++++++++++++++++++
 2 files changed, 77 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/pypdfium2/update.sh

diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index b11d48aa9d87..fbeaa7e823e9 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -3,8 +3,16 @@
   lib,
   pkgsCross,
   buildPythonPackage,
+  common-updater-scripts,
+  coreutils,
+  curl,
+  diffutils,
   fetchFromGitHub,
-  gitUpdater,
+  gnutar,
+  gzip,
+  jq,
+  nix,
+  nix-update,
   packaging,
   setuptools,
   pdfium,
@@ -13,6 +21,7 @@
   pytestCheckHook,
   removeReferencesTo,
   python,
+  writeShellApplication,
 }:
 
 let
@@ -87,9 +96,23 @@ buildPythonPackage rec {
   ];
 
   passthru = {
-    updateScript = gitUpdater {
-      allowedVersions = "^[.0-9]+$";
-    };
+    inherit ctypesgen;
+
+    updateScript = lib.getExe (writeShellApplication {
+      name = "pypdfium2-update";
+      runtimeInputs = [
+        common-updater-scripts
+        coreutils
+        curl
+        diffutils
+        gnutar
+        gzip
+        jq
+        nix
+        nix-update
+      ];
+      text = builtins.readFile ./update.sh;
+    });
     tests.cross = pkgsCross.aarch64-multiplatform.python3Packages.pypdfium2;
   };
 
diff --git a/pkgs/development/python-modules/pypdfium2/update.sh b/pkgs/development/python-modules/pypdfium2/update.sh
new file mode 100644
index 000000000000..0cf55c18bdd5
--- /dev/null
+++ b/pkgs/development/python-modules/pypdfium2/update.sh
@@ -0,0 +1,50 @@
+nix-update "$UPDATE_NIX_ATTR_PATH" --version-regex='^([0-9.]+)$' "$@"
+
+version=$(nix eval --raw --file . "$UPDATE_NIX_ATTR_PATH.version")
+release_date=$(
+  curl -fsSL "https://api.github.com/repos/pypdfium2-team/pypdfium2/commits/$version" |
+    jq -er '.commit.committer.date'
+)
+
+# The fork has no release tags. Select its head at the time of the release,
+# then verify it against the source bundled in the published distribution.
+rev=$(
+  curl -fsSL --get "https://api.github.com/repos/pypdfium2-team/ctypesgen/commits" \
+    --data-urlencode 'sha=pypdfium2' \
+    --data-urlencode "until=$release_date" \
+    --data-urlencode 'per_page=1' |
+    jq -er '.[0].sha'
+)
+
+sdist_url=$(
+  curl -fsSL "https://pypi.org/pypi/pypdfium2/$version/json" |
+    jq -er '.urls[] | select(.packagetype == "sdist") | .url'
+)
+
+workdir=$(mktemp -d)
+trap 'rm -rf "$workdir"' EXIT
+
+extract_archive() {
+  local url="$1"
+  local destination="$2"
+
+  mkdir -p "$destination"
+  curl -fsSL "$url" | tar -xz --strip-components=1 -C "$destination"
+}
+
+extract_archive "$sdist_url" "$workdir/pypdfium2"
+extract_archive "https://github.com/pypdfium2-team/ctypesgen/archive/$rev.tar.gz" "$workdir/ctypesgen"
+
+if ! diff -qr "$workdir/pypdfium2/deps/ctypesgen/src" "$workdir/ctypesgen/src"; then
+  echo "ctypesgen $rev does not match the source bundled with pypdfium2 $version" >&2
+  exit 1
+fi
+
+current_rev=$(nix eval --raw --file . "$UPDATE_NIX_ATTR_PATH.ctypesgen.rev")
+if [[ "$rev" != "$current_rev" ]]; then
+  update-source-version \
+    "$UPDATE_NIX_ATTR_PATH" \
+    --source-key=ctypesgen \
+    --rev="$rev" \
+    --ignore-same-version
+fi
