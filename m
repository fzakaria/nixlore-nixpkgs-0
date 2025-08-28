From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.orbax-checkpoint: 0.11.23 -> 0.11.24
Date: Thu, 28 Aug 2025 21:07:04 +0000
Message-ID: <438030.patch.4516f8e8066c@nixpkgs.nixlore.dev>
In-Reply-To: <438030@nixpkgs.nixlore.dev>
References: <438030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438030/commits/4516f8e8066ca5ae6b8fb20c56858596e7a3fd2d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/orbax/compare/v0.11.23...v0.11.24

Changelog: https://github.com/google/orbax/blob/v0.11.24/checkpoint/CHANGELOG.md
---
 .../python-modules/orbax-checkpoint/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index 3cd50a43bd36..39ab30636369 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage rec {
   pname = "orbax-checkpoint";
-  version = "0.11.23";
+  version = "0.11.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "orbax";
     tag = "v${version}";
-    hash = "sha256-bP6gkHxbWraXCjnSPntYKFCU0qjT9trXwnrP9pI/93k=";
+    hash = "sha256-B01m7jnmkxe2/VHhi+U0XDCwPornTi34v8cY/BBpftg=";
   };
 
   sourceRoot = "${src.name}/checkpoint";
@@ -107,6 +107,10 @@ buildPythonPackage rec {
     # https://github.com/google/orbax/issues/1580
     "orbax/checkpoint/experimental/emergency/"
 
+    # E   FileNotFoundError: [Errno 2] No such file or directory:
+    # '/build/absl_testing/DefaultSnapshotTest/runTest/root/path/to/source/data.txt'
+    "orbax/checkpoint/_src/path/snapshot/snapshot_test.py"
+
     # Circular dependency flax
     "orbax/checkpoint/_src/metadata/empty_values_test.py"
     "orbax/checkpoint/_src/metadata/tree_rich_types_test.py"
