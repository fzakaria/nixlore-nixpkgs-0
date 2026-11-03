From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.angr: add coordinated update script
Date: Tue, 03 Nov 2026 19:01:56 +0000
Message-ID: <582795.patch.30d6f879020c@nixpkgs.nixlore.dev>
In-Reply-To: <582795@nixpkgs.nixlore.dev>
References: <582795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582795/commits/30d6f879020c89d2ba846f58873d88c6fa71cdda
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select the latest plain release shared by angr, archinfo, cle, pyvex,
angr-management and the binaries fixtures. Refresh source, Cargo and
fixture hashes together, and emit metadata for per-package commits
through update.nix.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/angr/default.nix           |  7 ++-
 .../python-modules/angr/update.nix            | 22 ++++++++++
 .../development/python-modules/angr/update.sh | 43 +++++++++++++++++++
 .../python-modules/cle/default.nix            | 22 +++++-----
 4 files changed, 81 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/python-modules/angr/update.nix
 create mode 100644 pkgs/development/python-modules/angr/update.sh

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index f97ea574d5f1..8f328ee8f773 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -4,6 +4,7 @@
   archinfo,
   buildPythonPackage,
   cachetools,
+  callPackage,
   capstone,
   cargo,
   cffi,
@@ -47,7 +48,6 @@
 buildPythonPackage (finalAttrs: {
   pname = "angr";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
-  # nixpkgs-update: no auto update
   version = "10.0.4";
   pyproject = true;
 
@@ -148,6 +148,11 @@ buildPythonPackage (finalAttrs: {
     "pyvex"
   ];
 
+  passthru.updateScript = {
+    command = [ (lib.getExe (callPackage ./update.nix { })) ];
+    supportedFeatures = [ "commit" ];
+  };
+
   passthru.tests.smoke =
     runCommandCC "angr-smoke-test"
       {
diff --git a/pkgs/development/python-modules/angr/update.nix b/pkgs/development/python-modules/angr/update.nix
new file mode 100644
index 000000000000..ac4ccfaf5d12
--- /dev/null
+++ b/pkgs/development/python-modules/angr/update.nix
@@ -0,0 +1,22 @@
+{
+  coreutils,
+  git,
+  gnused,
+  jq,
+  nix,
+  nix-update,
+  writeShellApplication,
+}:
+
+writeShellApplication {
+  name = "angr-update";
+  runtimeInputs = [
+    coreutils
+    git
+    gnused
+    jq
+    nix
+    nix-update
+  ];
+  text = builtins.readFile ./update.sh;
+}
diff --git a/pkgs/development/python-modules/angr/update.sh b/pkgs/development/python-modules/angr/update.sh
new file mode 100644
index 000000000000..e7f85a3dda80
--- /dev/null
+++ b/pkgs/development/python-modules/angr/update.sh
@@ -0,0 +1,43 @@
+# Run from the nixpkgs root.
+workdir=$(mktemp -d)
+trap 'rm -rf "$workdir"' EXIT
+
+# Upstream publishes these repositories separately. Only select a release
+# available everywhere, including CLE's fixtures, before changing any files.
+repos=(angr archinfo cle pyvex angr-management binaries)
+for repo in "${repos[@]}"; do
+    git ls-remote --tags --refs "https://github.com/angr/$repo.git" |
+        sed -nE 's@.*refs/tags/v([0-9]+\.[0-9]+\.[0-9]+)$@\1@p' |
+        LC_ALL=C sort -u > "$workdir/$repo"
+    if [[ $repo == angr ]]; then
+        cp "$workdir/$repo" "$workdir/common"
+    else
+        LC_ALL=C comm -12 "$workdir/common" "$workdir/$repo" > "$workdir/next"
+        mv "$workdir/next" "$workdir/common"
+    fi
+done
+
+version=$(sort -V "$workdir/common" | tail -n1)
+if [[ -z $version ]]; then
+    echo "No coordinated angr release found." >&2
+    exit 1
+fi
+
+: > "$workdir/changes"
+for package in python3Packages.{archinfo,pyvex,cle,angr} angr-management; do
+    metadata=$(nix-instantiate --eval --strict --json --expr "
+        let package = (import ./. {}).$package; in {
+            oldVersion = package.version;
+            files = [ (builtins.head (builtins.match \"(.*):[0-9]+\" package.meta.position)) ];
+        }
+    ")
+    args=(--version="$version")
+    if [[ $package == python3Packages.cle ]]; then
+        args+=(--custom-dep=binaries)
+    fi
+    nix-update "$package" "${args[@]}" >&2
+    jq --arg attrPath "$package" --arg newVersion "$version" \
+        'select(.oldVersion != $newVersion) | . + {attrPath: $attrPath, newVersion: $newVersion}' \
+        <<< "$metadata" >> "$workdir/changes"
+done
+jq -s . "$workdir/changes"
diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index fe2ff3188721..d82c0b8811c3 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -62,18 +62,16 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  preCheck =
-    let
-      binaries = fetchFromGitHub {
-        owner = "angr";
-        repo = "binaries";
-        tag = "v${finalAttrs.version}";
-        hash = "sha256-EfmNEokXDCbiBpxQLhM1XG2hI/+n+QIFS3eNlEMdbe4=";
-      };
-    in
-    ''
-      ln -s ${binaries} ../binaries
-    '';
+  preCheck = ''
+    ln -s ${finalAttrs.passthru.binaries} ../binaries
+  '';
+
+  passthru.binaries = fetchFromGitHub {
+    owner = "angr";
+    repo = "binaries";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EfmNEokXDCbiBpxQLhM1XG2hI/+n+QIFS3eNlEMdbe4=";
+  };
 
   disabledTests = [
     # Require the optional unfree pyxdia dependency.
