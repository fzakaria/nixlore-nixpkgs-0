From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdfium2: 5.14.0 -> 5.15.1
Date: Sun, 08 Nov 2026 23:19:30 +0000
Message-ID: <585176.patch.005607d42905@nixpkgs.nixlore.dev>
In-Reply-To: <585176@nixpkgs.nixlore.dev>
References: <585176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585176/commits/005607d42905ab903d7edec4299f43ffd0048742
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypdfium2/default.nix      | 62 ++++---------------
 .../python-modules/pypdfium2/update.sh        | 50 ---------------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 13 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pypdfium2/update.sh

diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index 75b8c8e9b016..c7e6ad37ace9 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -3,16 +3,7 @@
   lib,
   pkgsCross,
   buildPythonPackage,
-  common-updater-scripts,
-  coreutils,
-  curl,
-  diffutils,
-  fetchFromGitHub,
-  gnutar,
-  gzip,
-  jq,
-  nix,
-  nix-update,
+  fetchPypi,
   packaging,
   setuptools,
   pdfium,
@@ -21,29 +12,18 @@
   pytestCheckHook,
   removeReferencesTo,
   python,
-  writeShellApplication,
 }:
 
-let
-  # Use the fork revision bundled with this release's source distribution.
-  ctypesgen = fetchFromGitHub {
-    owner = "pypdfium2-team";
-    repo = "ctypesgen";
-    rev = "4ddc2b2cdc4daefb0be450e8b5152e11337e9e3c";
-    hash = "sha256-S98kIimLZa3wJ5aKlADYOkqxsOhUlLqLHogC7Id0vVo=";
-  };
-in
 buildPythonPackage rec {
   pname = "pypdfium2";
-  version = "5.14.0";
+  version = "5.15.1";
   pyproject = true;
 
-  # Use GitHub because the PyPI source distribution excludes the test suite.
-  src = fetchFromGitHub {
-    owner = "pypdfium2-team";
-    repo = "pypdfium2";
-    tag = version;
-    hash = "sha256-KnZkIbV1ke0tL+VdUOkHElZXVrJixNBBoD0fpLPHNbY=";
+  # Use pypi source distribution because it includes their ctypegen fork,
+  # which saves us some hassle keeping multiple checkouts aligned.
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-tGVqDvziG+fyQpA4zj+7QXZEVl/FCFjmWq7SOAHzPUI=";
   };
 
   build-system = [
@@ -51,11 +31,6 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  postPatch = ''
-    mkdir -p deps
-    ln -s ${ctypesgen} deps/ctypesgen
-  '';
-
   nativeBuildInputs = [
     removeReferencesTo
   ];
@@ -83,7 +58,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # Avoid collecting ctypesgen's tests, which also define tests.conftest.
+  # The source distribution omits this empty directory used by the tests.
+  preCheck = ''
+    mkdir -p tests/output
+  '';
+
   enabledTestPaths = [ "tests" ];
 
   disabledTestPaths = [
@@ -96,23 +75,6 @@ buildPythonPackage rec {
   ];
 
   passthru = {
-    inherit ctypesgen;
-
-    updateScript = lib.getExe (writeShellApplication {
-      name = "pypdfium2-update";
-      runtimeInputs = [
-        common-updater-scripts
-        coreutils
-        curl
-        diffutils
-        gnutar
-        gzip
-        jq
-        nix
-        nix-update
-      ];
-      text = builtins.readFile ./update.sh;
-    });
     tests.cross = pkgsCross.aarch64-multiplatform.python3Packages.pypdfium2;
   };
 
diff --git a/pkgs/development/python-modules/pypdfium2/update.sh b/pkgs/development/python-modules/pypdfium2/update.sh
deleted file mode 100644
index 0cf55c18bdd5..000000000000
--- a/pkgs/development/python-modules/pypdfium2/update.sh
+++ /dev/null
@@ -1,50 +0,0 @@
-nix-update "$UPDATE_NIX_ATTR_PATH" --version-regex='^([0-9.]+)$' "$@"
-
-version=$(nix eval --raw --file . "$UPDATE_NIX_ATTR_PATH.version")
-release_date=$(
-  curl -fsSL "https://api.github.com/repos/pypdfium2-team/pypdfium2/commits/$version" |
-    jq -er '.commit.committer.date'
-)
-
-# The fork has no release tags. Select its head at the time of the release,
-# then verify it against the source bundled in the published distribution.
-rev=$(
-  curl -fsSL --get "https://api.github.com/repos/pypdfium2-team/ctypesgen/commits" \
-    --data-urlencode 'sha=pypdfium2' \
-    --data-urlencode "until=$release_date" \
-    --data-urlencode 'per_page=1' |
-    jq -er '.[0].sha'
-)
-
-sdist_url=$(
-  curl -fsSL "https://pypi.org/pypi/pypdfium2/$version/json" |
-    jq -er '.urls[] | select(.packagetype == "sdist") | .url'
-)
-
-workdir=$(mktemp -d)
-trap 'rm -rf "$workdir"' EXIT
-
-extract_archive() {
-  local url="$1"
-  local destination="$2"
-
-  mkdir -p "$destination"
-  curl -fsSL "$url" | tar -xz --strip-components=1 -C "$destination"
-}
-
-extract_archive "$sdist_url" "$workdir/pypdfium2"
-extract_archive "https://github.com/pypdfium2-team/ctypesgen/archive/$rev.tar.gz" "$workdir/ctypesgen"
-
-if ! diff -qr "$workdir/pypdfium2/deps/ctypesgen/src" "$workdir/ctypesgen/src"; then
-  echo "ctypesgen $rev does not match the source bundled with pypdfium2 $version" >&2
-  exit 1
-fi
-
-current_rev=$(nix eval --raw --file . "$UPDATE_NIX_ATTR_PATH.ctypesgen.rev")
-if [[ "$rev" != "$current_rev" ]]; then
-  update-source-version \
-    "$UPDATE_NIX_ATTR_PATH" \
-    --source-key=ctypesgen \
-    --rev="$rev" \
-    --ignore-same-version
-fi
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f2f454aa1514..bd83ea8d448c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16000,9 +16000,7 @@ self: super: with self; {
 
   pypdf3 = callPackage ../development/python-modules/pypdf3 { };
 
-  pypdfium2 = callPackage ../development/python-modules/pypdfium2 {
-    inherit (pkgs) jq;
-  };
+  pypdfium2 = callPackage ../development/python-modules/pypdfium2 { };
 
   pypeg2 = callPackage ../development/python-modules/pypeg2 { };
 
