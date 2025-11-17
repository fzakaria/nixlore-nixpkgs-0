From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.datatable: unstable-2022-12-15 -> 1.1.0
Date: Mon, 17 Nov 2025 03:19:14 +0000
Message-ID: <462456.patch.aedfb759828c@nixpkgs.nixlore.dev>
In-Reply-To: <462456@nixpkgs.nixlore.dev>
References: <462456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462456/commits/aedfb759828c0de972772d978703fde721f20c3e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datatable/default.nix      | 30 ++++++++++++++-----
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
index 95366472ac9c..573e24154f85 100644
--- a/pkgs/development/python-modules/datatable/default.nix
+++ b/pkgs/development/python-modules/datatable/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pipInstallHook,
+  pythonAtLeast,
   blessed,
   docutils,
   llvm,
@@ -13,28 +14,41 @@
 
 buildPythonPackage rec {
   pname = "datatable";
-  # python 3.10+ support is not in the 1.0.0 release
-  version = "unstable-2022-12-15";
+  version = "1.1.0";
   format = "pyproject";
 
+  disabled = pythonAtLeast "3.13";
+
   src = fetchFromGitHub {
     owner = "h2oai";
     repo = "datatable";
-    rev = "9522f0833d3e965656396de4fffebd882d39c25d";
-    hash = "sha256-lEXQwhx2msnJkkRrTkAwYttlYTISyH/Z7dSalqRrOhI=";
+    tag = "v${version}";
+    hash = "sha256-U6FYqjbVed/Qsxj/8bgwRd2UlK0dq/i61Fg56Br+lzs=";
   };
 
   postPatch = ''
     # tarball doesn't appear to have been shipped totally ready-to-build
     substituteInPlace ci/ext.py \
-      --replace \
+      --replace-fail \
         'shell_cmd(["git"' \
         '"0000000000000000000000000000000000000000" or shell_cmd(["git"'
-    # TODO revert back to use ${version} when bumping to the next stable release
-    echo '1.0' > VERSION.txt
+    echo '${version}' > VERSION.txt
 
     # don't make assumptions about architecture
-    sed -i '/-m64/d' ci/ext.py
+    substituteInPlace ci/ext.py \
+      --replace-fail \
+        'ext.compiler.add_linker_flag("-m64")' \
+        'pass  # removed -m64 flag assumption'
+
+    # Fix flatbuffers span const member assignment issue
+    # Remove const from member variables to allow assignment operator to work
+    substituteInPlace src/core/lib/flatbuffers/stl_emulation.h \
+      --replace-fail \
+        'pointer const data_;' \
+        'pointer data_;' \
+      --replace-fail \
+        'const size_type count_;' \
+        'size_type count_;'
   '';
   DT_RELEASE = "1";
 
