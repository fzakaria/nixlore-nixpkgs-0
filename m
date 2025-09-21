From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dbt-common: add updateScript
Date: Sun, 21 Sep 2025 01:26:06 +0000
Message-ID: <444827.patch.8dc6982eed0e@nixpkgs.nixlore.dev>
In-Reply-To: <444827@nixpkgs.nixlore.dev>
References: <444827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444827/commits/8dc6982eed0e065b95aef6afb124b6fc2d807ff8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbt-common/default.nix     | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 3f44d1da7e43..173edf5b5d1f 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  writeScript,
 
   # build-system
   hatchling,
@@ -27,7 +28,7 @@
   pytest-xdist,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "dbt-common";
   version = "1.28.0-unstable-2025-08-14";
   pyproject = true;
@@ -80,6 +81,27 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "dbt_common" ];
 
+  passthru.updateScript = writeScript "update-dbt-common" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p git common-updater-scripts perl
+
+    tmpdir="$(mktemp -d)"
+    git clone --depth=1 "${src.gitRepoUrl}" "$tmpdir"
+
+    pushd "$tmpdir"
+
+    newVersionNumber=$(perl -pe 's/version = "([\d.]+)"/$1/' dbt_common/__about__.py | tr -d '\n')
+    newRevision=$(git show -s --pretty='format:%H')
+    newDate=$(git show -s --pretty='format:%cs')
+    newVersion="$newVersionNumber-unstable-$newDate"
+    popd
+
+    rm -rf "$tmpdir"
+    update-source-version --rev="$newRevision" "python3Packages.dbt-common" "$newVersion"
+    perl -pe 's/^(.*version = ")([\d\.]+)(.*)$/''${1}'"''${newVersion}"'";/' \
+      -i 'pkgs/development/python-modules/dbt-common/default.nix'
+  '';
+
   meta = {
     description = "Shared common utilities for dbt-core and adapter implementations use";
     homepage = "https://github.com/dbt-labs/dbt-common";
